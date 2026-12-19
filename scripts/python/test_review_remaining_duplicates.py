"""Offline regression checks for the post-merge audit."""
import unittest

from review_remaining_duplicates import audit, isbn13, prepare


def book(i, **values):
    row = dict(id=i, title="Algèbre générale", authors="A. Martin", publisher="Éditions Ellipses",
               year=None, edition=None, volume=None, isbn=None, subtitle=None, language=None,
               locations=[], dependency=False, sources=1)
    return prepare(row | values)


def compare(*rows):
    return {(r["a_id"], r["b_id"]): (status, r)
            for status, r in audit({b["id"]: b for b in rows}, {}, {})}


class ReviewTests(unittest.TestCase):
    def test_isbn(self):
        self.assertEqual(isbn13("2-7298-3418-4"), "9782729834180")
        self.assertEqual(isbn13("0-8044-2957-X"), "9780804429573")
        self.assertEqual(isbn13("9782729834181"), "")
        self.assertEqual(isbn13("2729834180"), "")
        self.assertEqual(isbn13(None), "")

    def test_equivalent_editions(self):
        a = book(1, edition="2e édition", isbn="2729834184")
        b = book(2, title="ALGEBRE, generale", authors="MARTIN A.", publisher="Ellipses",
                 edition="2", isbn="9782729834180")
        self.assertEqual(compare(a, b)[1, 2][0], "likely")
        revised = book(3, edition="2e édition revue", isbn="9782729834180")
        self.assertEqual(compare(a, revised)[1, 3][0], "conflicts")

    def test_conflicting_years_even_with_shared_isbn(self):
        a = book(1, isbn="2842251865", year=2015)
        b = book(2, isbn="9782842251864", year=2014, title="A different title")
        status, row = compare(a, b)[1, 2]
        self.assertEqual((status, row["match"], row["conflicts"]), ("conflicts", "ISBN", "year"))

    def test_competing_editions(self):
        rows = compare(book(1), book(2, year=1998), book(3, year=2004))
        self.assertEqual(rows[2, 3][0], "conflicts")
        for pair in [(1, 2), (1, 3)]:
            self.assertIn("competing editions", rows[pair][1]["cautions"])

    def test_incomplete_or_unsafe_matches(self):
        for other in (book(2, authors=None), book(2, authors="A. Martin; B. Smith"),
                      book(2, authors="J. Martin"), book(2, dependency=True), book(2, locations=[4])):
            self.assertEqual(compare(book(1, locations=[4]), other)[1, 2][0], "review")
        self.assertFalse(compare(book(1), book(2, authors="A. Smith")))

    def test_distinct_parts_and_tracks(self):
        for x, y in (("I", "II"), ("MP", "MPSI"), ("Algèbre", "Analyse"), ("M", "M′")):
            prefix = "Cours et exercices de mathématiques pour les concours scientifiques "
            pair = compare(book(1, title=prefix+x), book(2, title=prefix+y))
            self.assertEqual(pair[1, 2][0], "conflicts")
        self.assertEqual(compare(book(1), book(2, volume="Tome 1"))[1, 2][0], "conflicts")

    def test_typo_review_and_different_numbers(self):
        self.assertEqual(compare(book(1, title="Analyse fonctionelle"),
                                 book(2, title="Analyse fonctionnelle"))[1, 2][0], "review")
        self.assertFalse(compare(book(1, title="Analyse fonctionnelle 1"),
                                 book(2, title="Analyse fonctionnelle 2")))


if __name__ == "__main__":
    unittest.main()
