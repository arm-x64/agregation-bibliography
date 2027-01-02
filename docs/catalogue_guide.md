# Catalogue guide

[Return to the README](../README.md)

## Historical checkpoints and review

| Stage | Book records | What it contains |
| --- | ---: | --- |
| [Historical snapshot](../dump/agregation-authors-1797767456.dump) | 2,509 | Reviewed author credits stored as text in the `book` table |
| [Editorial checkpoint](../scripts/bash/replay_editorial_review_offline.sh) | 2,496 | Linked authors and source corrections through step 18 |
| [Reviewed catalogue](../dump/agregation-reviewed-2310.dump) · [SHA-256](../dump/agregation-reviewed-2310.dump.sha256) | 2,310 | Step 213, 1,089 author records and 3,327 credits; keep for replay |
| [Enriched catalogue](../dump/agregation-enriched-2310-320.dump) · [SHA-256](../dump/agregation-enriched-2310-320.dump.sha256) | 2,310 | [Step 320](../logs/metadata/320_execution.md), 1,203 author records and 3,865 credits |
| [Catalogue with prerequisites](../dump/agregation-enriched-2310-324.dump) · [SHA-256](../dump/agregation-enriched-2310-324.dump.sha256) | 2,310 | Step 324 adds 22 direct dependencies to the step 320 metadata |
| [Before the six new print editions](../dump/agregation-enriched-2310-325.dump) · [SHA-256](../dump/agregation-enriched-2310-325.dump.sha256) | 2,310 | Step 325 extends the graph to 24 direct dependencies and 68 reachable pairs |
| [Before steps 327–329](../dump/agregation-enriched-2316-326.dump) · [SHA-256](../dump/agregation-enriched-2316-326.dump.sha256) | 2,316 | [Step 326](326_candidates.md) adds six editions, eleven authors and six source links |
| [Study graph before subject enrichment](../dump/agregation-enriched-2316-327.dump) · [SHA-256](../dump/agregation-enriched-2316-327.dump.sha256) | 2,316 | [Step 327](327_study_paths.md) adds six essential and two recommended prerequisites. The other 22 fingerprints match step 326. |
| [Before the new study paths](../dump/agregation-enriched-2320-329.dump) · [SHA-256](../dump/agregation-enriched-2320-329.dump.sha256) | 2,320 | [Step 328](328_subjects.md) fills 13 subjects and [329](329_candidates.md) adds four print editions. The graph still has 32 dependencies. |
| [Before the second subject review](../dump/agregation-enriched-2320-330.dump) · [SHA-256](../dump/agregation-enriched-2320-330.dump.sha256) | 2,320 | [Step 330](330_study_paths.md) adds six links. The 22 fingerprints outside the graph match step 329. |
| [Before the third subject review](../dump/agregation-enriched-2320-331.dump) · [SHA-256](../dump/agregation-enriched-2320-331.dump.sha256) | 2,320 | [Step 331](331_subjects.md) fills 70 domains; both the graph and the other 21 fingerprints are unchanged. |
| [Before the fourth subject review](../dump/agregation-enriched-2320-332.dump) · [SHA-256](../dump/agregation-enriched-2320-332.dump.sha256) | 2,320 | [Step 332 subjects](332_subjects.md) and [geometry paths](332_study_paths.md): 347 classifications and eight edges. |
| [Before the fifth subject review](../dump/agregation-enriched-2320-333.dump) · [SHA-256](../dump/agregation-enriched-2320-333.dump.sha256) | 2,320 | [Step 333 subjects](333_subjects.md) and [discrete mathematics paths](333_study_paths.md): 713 classifications and eleven edges. |
| [Before the sixth subject review](../dump/agregation-enriched-2320-334.dump) · [SHA-256](../dump/agregation-enriched-2320-334.dump.sha256) | 2,320 | [Step 334 subjects](334_subjects.md) and [arithmetic paths](334_study_paths.md): 162 classifications and nine edges. |
| [Before the seventh subject review](../dump/agregation-enriched-2320-335.dump) · [SHA-256](../dump/agregation-enriched-2320-335.dump.sha256) | 2,320 | [Step 335 subjects](335_subjects.md) and [Fourier paths](335_study_paths.md): 96 classifications and ten edges. |
| [Before residual subject review](../dump/agregation-enriched-2320-336.dump) · [SHA-256](../dump/agregation-enriched-2320-336.dump.sha256) | 2,320 | [Step 336 subjects](336_subjects.md) and [probability paths](336_study_paths.md): 151 classifications and eleven edges. |
| [Before edition review](../dump/agregation-enriched-2320-337.dump) · [SHA-256](../dump/agregation-enriched-2320-337.dump.sha256) | 2,320 | [Step 337 subjects](337_subjects.md) and [functional analysis paths](337_study_paths.md): 39 classifications and twelve edges. |
| [Previous catalogue](../dump/agregation-enriched-2320-338.dump) · [SHA-256](../dump/agregation-enriched-2320-338.dump.sha256) | 2,320 | [Step 338 metadata](338_metadata.md) and [topology paths](338_study_paths.md): 14 ISBNs, one year and eight edges. |
| [Previous catalogue](../dump/agregation-enriched-2320-339.dump) · [SHA-256](../dump/agregation-enriched-2320-339.dump.sha256) | 2,320 | [Step 339 metadata](339_metadata.md): 13 ISBNs, graph unchanged. |
| [Step 340 catalogue](../dump/agregation-enriched-2320-340.dump) · [SHA-256](../dump/agregation-enriched-2320-340.dump.sha256) | 2,320 | [Step 340 metadata](340_metadata.md): four ISBNs and nine edition labels, graph unchanged. |
| [Step 341 catalogue](../dump/agregation-enriched-2320-341.dump) · [SHA-256](../dump/agregation-enriched-2320-341.dump.sha256) | 2,320 | [Step 341 metadata](341_metadata.md): six ISBNs, three years and six edition labels; graph unchanged. [Non-destructive duplicate review](341_duplicate_audit.md). |
| [Step 342](../dump/agregation-enriched-2320-342.dump) · [SHA-256](../dump/agregation-enriched-2320-342.dump.sha256) | 2,320 | [Step 342 ISBNs](342_metadata.md): 24 verified ISBNs only; graph unchanged. [CY guide audit](342_cyu_isbn_audit.md). |
| [Step 343](../dump/agregation-enriched-2320-343.dump) · [SHA-256](../dump/agregation-enriched-2320-343.dump.sha256) | 2,320 | [Step 343 ISBNs](343_metadata.md): 8 verified ISBNs only; graph unchanged. |
| [Step 344](../dump/agregation-enriched-2320-344.dump) · [SHA-256](../dump/agregation-enriched-2320-344.dump.sha256) | 2,320 | [Step 344 ISBNs](344_metadata.md): 16 verified ISBNs only; graph unchanged. |
| [Step 345](../dump/agregation-enriched-2320-345.dump) · [SHA-256](../dump/agregation-enriched-2320-345.dump.sha256) | 2,320 | [Step 345 ISBNs](345_metadata.md): 12 verified ISBNs only; graph unchanged. |
| [Step 346](../dump/agregation-enriched-2320-346.dump) · [SHA-256](../dump/agregation-enriched-2320-346.dump.sha256) | 2,320 | [Step 346 ISBNs](346_metadata.md): 6 verified ISBNs only; graph unchanged. |
| [Step 347](../dump/agregation-enriched-2320-347.dump) · [SHA-256](../dump/agregation-enriched-2320-347.dump.sha256) | 2,320 | [Step 347 ISBNs](347_metadata.md): 5 verified ISBNs only; graph unchanged. |
| [Step 348](../dump/agregation-enriched-2320-348.dump) · [SHA-256](../dump/agregation-enriched-2320-348.dump.sha256) | 2,320 | [Step 348 ISBNs](348_metadata.md): 5 verified ISBNs only; graph unchanged. |
| [Step 349](../dump/agregation-enriched-2320-349.dump) · [SHA-256](../dump/agregation-enriched-2320-349.dump.sha256) | 2,320 | [Step 349 ISBNs](349_metadata.md): 7 verified ISBNs only; graph unchanged. |
| [Step 350](../dump/agregation-enriched-2320-350.dump) · [SHA-256](../dump/agregation-enriched-2320-350.dump.sha256) | 2,320 | [Step 350 ISBNs](350_metadata.md): 6 verified ISBNs only; graph unchanged. |
| [Step 351](../dump/agregation-enriched-2320-351.dump) · [SHA-256](../dump/agregation-enriched-2320-351.dump.sha256) | 2,320 | [Step 351 ISBNs](351_metadata.md): 4 verified ISBNs only; graph unchanged. |
| [Step 352](../dump/agregation-enriched-2320-352.dump) · [SHA-256](../dump/agregation-enriched-2320-352.dump.sha256) | 2,320 | [Step 352 ISBNs](352_metadata.md): 2 verified ISBNs only; graph unchanged. |
| [Step 353](../dump/agregation-enriched-2320-353.dump) · [SHA-256](../dump/agregation-enriched-2320-353.dump.sha256) | 2,320 | [Step 353 ISBNs](353_metadata.md): 5 verified ISBNs only; graph unchanged. |
| [Step 354](../dump/agregation-enriched-2320-354.dump) · [SHA-256](../dump/agregation-enriched-2320-354.dump.sha256) | 2,320 | [Step 354 ISBNs](354_metadata.md): 8 verified ISBNs only; graph unchanged. |
| [Step 355](../dump/agregation-enriched-2320-355.dump) · [SHA-256](../dump/agregation-enriched-2320-355.dump.sha256) | 2,320 | [Step 355 ISBNs](355_metadata.md): 3 verified ISBNs only; graph unchanged. |
| [Step 356](../dump/agregation-enriched-2320-356.dump) · [SHA-256](../dump/agregation-enriched-2320-356.dump.sha256) | 2,320 | [Step 356 ISBNs](356_metadata.md): 3 verified ISBNs only; graph unchanged. |
| [Step 357](../dump/agregation-enriched-2320-357.dump) · [SHA-256](../dump/agregation-enriched-2320-357.dump.sha256) | 2,320 | [Step 357 ISBNs](357_metadata.md): 3 verified ISBNs only; graph unchanged. |
| [Step 358](../dump/agregation-enriched-2320-358.dump) · [SHA-256](../dump/agregation-enriched-2320-358.dump.sha256) | 2,320 | [Step 358 ISBNs](358_metadata.md): 4 verified ISBNs only; graph unchanged. |
| [Step 359](../dump/agregation-enriched-2320-359.dump) · [SHA-256](../dump/agregation-enriched-2320-359.dump.sha256) | 2,320 | [Step 359 ISBNs](359_metadata.md): 2 verified ISBNs only; graph unchanged. |
| [Step 360](../dump/agregation-enriched-2320-360.dump) · [SHA-256](../dump/agregation-enriched-2320-360.dump.sha256) | 2,320 | [Step 360 ISBNs](360_metadata.md): 1 verified ISBN only; graph unchanged. |
| [Step 362](../dump/agregation-enriched-2320-362.dump) · [SHA-256](../dump/agregation-enriched-2320-362.dump.sha256) | 2,320 | [Step 362 ISBNs](362_metadata.md): 5 verified ISBNs only; graph unchanged. |
| [Step 363](../dump/agregation-enriched-2320-363.dump) · [SHA-256](../dump/agregation-enriched-2320-363.dump.sha256) | 2,320 | [Step 363 ISBNs](363_metadata.md): 4 verified ISBNs only; graph unchanged. |
| [Step 365](../dump/agregation-enriched-2320-365.dump) · [SHA-256](../dump/agregation-enriched-2320-365.dump.sha256) | 2,320 | [Step 365 ISBNs](365_metadata.md): 1 verified ISBN only; graph unchanged. |
| [Step 366](../dump/agregation-enriched-2320-366.dump) · [SHA-256](../dump/agregation-enriched-2320-366.dump.sha256) | 2,320 | [Step 366 ISBNs](366_metadata.md): 2 verified ISBNs only; graph unchanged. |
| [Step 368](../dump/agregation-enriched-2320-368.dump) · [SHA-256](../dump/agregation-enriched-2320-368.dump.sha256) | 2,320 | [Step 368 ISBNs](368_metadata.md): 3 verified ISBNs only; graph unchanged. |
| [Step 369](../dump/agregation-enriched-2320-369.dump) · [SHA-256](../dump/agregation-enriched-2320-369.dump.sha256) | 2,320 | [Step 369 ISBNs](369_metadata.md): 2 verified ISBNs only; graph unchanged. |
| [Step 370](../dump/agregation-enriched-2320-370.dump) · [SHA-256](../dump/agregation-enriched-2320-370.dump.sha256) | 2,320 | [Step 370 ISBNs](370_metadata.md): 1 verified ISBN only; graph unchanged. |
| [Step 371](../dump/agregation-enriched-2320-371.dump) · [SHA-256](../dump/agregation-enriched-2320-371.dump.sha256) | 2,320 | [Step 371 ISBNs](371_metadata.md): 8 verified ISBNs only; graph unchanged. |
| [Step 372](../dump/agregation-enriched-2320-372.dump) · [SHA-256](../dump/agregation-enriched-2320-372.dump.sha256) | 2,320 | [Step 372 ISBNs](372_metadata.md): 5 verified ISBNs only; graph unchanged. |
| [Step 373](../dump/agregation-enriched-2320-373.dump) · [SHA-256](../dump/agregation-enriched-2320-373.dump.sha256) | 2,320 | [Step 373 ISBNs](373_metadata.md): 4 verified ISBNs only; graph unchanged. |
| [Step 374](../dump/agregation-enriched-2320-374.dump) · [SHA-256](../dump/agregation-enriched-2320-374.dump.sha256) | 2,320 | [Step 374 ISBNs](374_metadata.md): 10 verified ISBNs only; graph unchanged. |
| [Step 375](../dump/agregation-enriched-2320-375.dump) · [SHA-256](../dump/agregation-enriched-2320-375.dump.sha256) | 2,320 | [Step 375 ISBNs](375_metadata.md): 7 verified ISBNs only; graph unchanged. |
| [Step 376](../dump/agregation-enriched-2320-376.dump) · [SHA-256](../dump/agregation-enriched-2320-376.dump.sha256) | 2,320 | [Step 376 ISBNs](376_metadata.md): 3 verified ISBNs only; graph unchanged. |
| [Step 377](../dump/agregation-enriched-2320-377.dump) · [SHA-256](../dump/agregation-enriched-2320-377.dump.sha256) | 2,320 | [Step 377 ISBNs](377_metadata.md): 2 verified ISBNs only; graph unchanged. |
| [Step 378](../dump/agregation-enriched-2320-378.dump) · [SHA-256](../dump/agregation-enriched-2320-378.dump.sha256) | 2,320 | [Step 378 ISBNs](378_metadata.md): 1 verified ISBN only; graph unchanged. |
| [Step 379](../dump/agregation-enriched-2320-379.dump) · [SHA-256](../dump/agregation-enriched-2320-379.dump.sha256) | 2,320 | [Step 379 ISBNs](379_metadata.md): 2 verified ISBNs only; graph unchanged. |
| [Step 380](../dump/agregation-enriched-2320-380.dump) · [SHA-256](../dump/agregation-enriched-2320-380.dump.sha256) | 2,320 | [Step 380 ISBNs](380_metadata.md): 4 verified ISBNs only; graph unchanged. |
| [Step 381](../dump/agregation-enriched-2320-381.dump) · [SHA-256](../dump/agregation-enriched-2320-381.dump.sha256) | 2,320 | [Step 381 ISBNs](381_metadata.md): 1 verified ISBN only; graph unchanged. |
| [Step 382](../dump/agregation-enriched-2320-382.dump) · [SHA-256](../dump/agregation-enriched-2320-382.dump.sha256) | 2,320 | [Step 382 ISBNs](382_metadata.md): 1 verified ISBN only; graph unchanged. |
| [Step 383](../dump/agregation-enriched-2320-383.dump) · [SHA-256](../dump/agregation-enriched-2320-383.dump.sha256) | 2,320 | [Step 383 ISBNs](383_metadata.md): 1 verified ISBN only; graph unchanged. |
| [Step 384](../dump/agregation-enriched-2320-384.dump) · [SHA-256](../dump/agregation-enriched-2320-384.dump.sha256) | 2,320 | [Step 384 ISBNs](384_metadata.md): 1 verified ISBN only; graph unchanged. |
| [Step 386](../dump/agregation-enriched-2320-386.dump) · [SHA-256](../dump/agregation-enriched-2320-386.dump.sha256) | 2,320 | [Step 386 metadata](386_metadata.md): 90 publication years and 25 edition labels; ISBNs and graph unchanged. |
| [Step 387](../dump/agregation-enriched-2320-387.dump) · [SHA-256](../dump/agregation-enriched-2320-387.dump.sha256) | 2,320 | [Step 387 metadata](387_metadata.md): 1 publication years and 14 edition labels; graph unchanged. |
| [Step 388](../dump/agregation-enriched-2320-388.dump) · [SHA-256](../dump/agregation-enriched-2320-388.dump.sha256) | 2,320 | [Step 388 metadata](388_metadata.md): 35 publication years and 3 edition labels; graph unchanged. |
| [Step 389](../dump/agregation-enriched-2320-389.dump) · [SHA-256](../dump/agregation-enriched-2320-389.dump.sha256) | 2,320 | [Step 389 metadata](389_metadata.md): 1 publication years and 9 edition labels; graph unchanged. |
| [Step 390](../dump/agregation-enriched-2320-390.dump) · [SHA-256](../dump/agregation-enriched-2320-390.dump.sha256) | 2,320 | [Step 390 metadata](390_metadata.md): 5 publication years and 13 edition labels; graph unchanged. |
| [Step 391](../dump/agregation-enriched-2320-391.dump) · [SHA-256](../dump/agregation-enriched-2320-391.dump.sha256) | 2,320 | [Step 391 metadata](391_metadata.md): 3 publication years and 10 edition labels; graph unchanged. |
| [Step 392](../dump/agregation-enriched-2320-392.dump) · [SHA-256](../dump/agregation-enriched-2320-392.dump.sha256) | 2,320 | [Step 392 metadata](392_metadata.md): 5 publication years and 7 edition labels; graph unchanged. |
| [Step 393](../dump/agregation-enriched-2320-393.dump) · [SHA-256](../dump/agregation-enriched-2320-393.dump.sha256) | 2,320 | [Step 393 metadata](393_metadata.md): 25 publication years and 2 edition labels; graph unchanged. |
| [Step 394](../dump/agregation-enriched-2320-394.dump) · [SHA-256](../dump/agregation-enriched-2320-394.dump.sha256) | 2,320 | [Step 394 metadata](394_metadata.md): 12 publication years and 1 edition labels; graph unchanged. |
| [Step 395](../dump/agregation-enriched-2320-395.dump) · [SHA-256](../dump/agregation-enriched-2320-395.dump.sha256) | 2,320 | [Step 395 metadata](395_metadata.md): 17 publication years; graph unchanged. |
| [Step 396](../dump/agregation-enriched-2320-396.dump) · [SHA-256](../dump/agregation-enriched-2320-396.dump.sha256) | 2,320 | [Step 396 metadata](396_metadata.md): 22 publication years; graph unchanged. |
| [Step 397](../dump/agregation-enriched-2320-397.dump) · [SHA-256](../dump/agregation-enriched-2320-397.dump.sha256) | 2,320 | [Step 397 metadata](397_metadata.md): 18 publication years; graph unchanged. |
| [Step 398](../dump/agregation-enriched-2320-398.dump) · [SHA-256](../dump/agregation-enriched-2320-398.dump.sha256) | 2,320 | [Step 398 metadata](398_metadata.md): 1 ISBNs, 3 publication years, and 11 edition labels; graph unchanged. |
| [Step 399](../dump/agregation-enriched-2320-399.dump) · [SHA-256](../dump/agregation-enriched-2320-399.dump.sha256) | 2,320 | [Step 399 metadata](399_metadata.md): 6 publication years and 6 edition labels; graph unchanged. |
| [Step 400](../dump/agregation-enriched-2320-400.dump) · [SHA-256](../dump/agregation-enriched-2320-400.dump.sha256) | 2,320 | [Step 400 metadata](400_metadata.md): 3 publication years and 3 edition labels; graph unchanged. |
| [Step 401](../dump/agregation-enriched-2320-401.dump) · [SHA-256](../dump/agregation-enriched-2320-401.dump.sha256) | 2,320 | [Step 401 metadata](401_metadata.md): 1 publication years and 6 edition labels; graph unchanged. |
| [Step 402](../dump/agregation-enriched-2320-402.dump) · [SHA-256](../dump/agregation-enriched-2320-402.dump.sha256) | 2,320 | [Step 402 metadata](402_metadata.md): 1 publication years and 9 edition labels; graph unchanged. |
| [Step 403](../dump/agregation-enriched-2320-403.dump) · [SHA-256](../dump/agregation-enriched-2320-403.dump.sha256) | 2,320 | [Step 403 metadata](403_metadata.md): 7 edition labels; graph unchanged. |
| [Step 404](../dump/agregation-enriched-2320-404.dump) · [SHA-256](../dump/agregation-enriched-2320-404.dump.sha256) | 2,320 | [Step 404 metadata](404_metadata.md): 2 publication years and 5 edition labels; graph unchanged. |
| [Step 405](../dump/agregation-enriched-2320-405.dump) · [SHA-256](../dump/agregation-enriched-2320-405.dump.sha256) | 2,320 | [Step 405 metadata](405_metadata.md): 2 publication years and 7 edition labels; graph unchanged. |
| [Step 406](../dump/agregation-enriched-2320-406.dump) · [SHA-256](../dump/agregation-enriched-2320-406.dump.sha256) | 2,320 | [Step 406 metadata](406_metadata.md): 3 publication years and 5 edition labels; graph unchanged. |
| [Step 407](../dump/agregation-enriched-2320-407.dump) · [SHA-256](../dump/agregation-enriched-2320-407.dump.sha256) | 2,320 | [Step 407 metadata](407_metadata.md): 3 publication years and 6 edition labels; graph unchanged. |
| [Step 408](../dump/agregation-enriched-2320-408.dump) · [SHA-256](../dump/agregation-enriched-2320-408.dump.sha256) | 2,320 | [Step 408 metadata](408_metadata.md): 5 publication years and 3 edition labels; graph unchanged. |
| [Step 409](../dump/agregation-enriched-2320-409.dump) · [SHA-256](../dump/agregation-enriched-2320-409.dump.sha256) | 2,320 | [Step 409 metadata](409_metadata.md): 2 publication years and 6 edition labels; graph unchanged. |
| [Step 410](../dump/agregation-enriched-2320-410.dump) · [SHA-256](../dump/agregation-enriched-2320-410.dump.sha256) | 2,320 | [Step 410 metadata](410_metadata.md): 9 edition labels; graph unchanged. |
| [Step 411](../dump/agregation-enriched-2320-411.dump) · [SHA-256](../dump/agregation-enriched-2320-411.dump.sha256) | 2,320 | [Step 411 metadata](411_metadata.md): 1 publication years and 8 edition labels; graph unchanged. |
| [Step 412](../dump/agregation-enriched-2320-412.dump) · [SHA-256](../dump/agregation-enriched-2320-412.dump.sha256) | 2,320 | [Step 412 metadata](412_metadata.md): 2 publication years and 7 edition labels; graph unchanged. |
| [Step 413](../dump/agregation-enriched-2320-413.dump) · [SHA-256](../dump/agregation-enriched-2320-413.dump.sha256) | 2,320 | [Step 413 metadata](413_metadata.md): 1 publication years and 9 edition labels; graph unchanged. |
| [Step 414](../dump/agregation-enriched-2320-414.dump) · [SHA-256](../dump/agregation-enriched-2320-414.dump.sha256) | 2,320 | [Step 414 metadata](414_metadata.md): 15 edition labels; graph unchanged. |
| [Step 415](../dump/agregation-enriched-2320-415.dump) · [SHA-256](../dump/agregation-enriched-2320-415.dump.sha256) | 2,320 | [Step 415 metadata](415_metadata.md): 10 edition labels; graph unchanged. |
| [Step 416](../dump/agregation-enriched-2320-416.dump) · [SHA-256](../dump/agregation-enriched-2320-416.dump.sha256) | 2,320 | [Step 416 metadata](416_metadata.md): 6 edition labels; graph unchanged. |
| [Step 417](../dump/agregation-enriched-2320-417.dump) · [SHA-256](../dump/agregation-enriched-2320-417.dump.sha256) | 2,320 | [Step 417 metadata](417_metadata.md): 9 edition labels; graph unchanged. |
| [Step 418](../dump/agregation-enriched-2320-418.dump) · [SHA-256](../dump/agregation-enriched-2320-418.dump.sha256) | 2,320 | [Step 418 metadata](418_metadata.md): 7 edition labels; graph unchanged. |
| [Step 419](../dump/agregation-enriched-2320-419.dump) · [SHA-256](../dump/agregation-enriched-2320-419.dump.sha256) | 2,320 | [Step 419 metadata](419_metadata.md): 5 edition labels; graph unchanged. |
| [Step 420](../dump/agregation-enriched-2320-420.dump) · [SHA-256](../dump/agregation-enriched-2320-420.dump.sha256) | 2,320 | [Step 420 metadata](420_metadata.md): 1 publication year; graph unchanged. |
| [Step 421](../dump/agregation-enriched-2320-421.dump) · [SHA-256](../dump/agregation-enriched-2320-421.dump.sha256) | 2,320 | [Step 421 metadata](421_metadata.md): 12 edition labels; graph unchanged. |
| [Step 422](../dump/agregation-enriched-2320-422.dump) · [SHA-256](../dump/agregation-enriched-2320-422.dump.sha256) | 2,320 | [Step 422 metadata](422_metadata.md): 2 publication years and 1 edition label; graph unchanged. |
| [Step 423](../dump/agregation-enriched-2320-423.dump) · [SHA-256](../dump/agregation-enriched-2320-423.dump.sha256) | 2,320 | [Step 423 metadata](423_metadata.md): 3 edition labels; graph unchanged. |
| [Step 424](../dump/agregation-enriched-2320-424.dump) · [SHA-256](../dump/agregation-enriched-2320-424.dump.sha256) | 2,320 | [Step 424 metadata](424_metadata.md): 3 edition labels; graph unchanged. |
| [Step 425](../dump/agregation-enriched-2320-425.dump) · [SHA-256](../dump/agregation-enriched-2320-425.dump.sha256) | 2,320 | [Step 425 metadata](425_metadata.md): 1 publication year; graph unchanged. |
| [Step 426](../dump/agregation-enriched-2320-426.dump) · [SHA-256](../dump/agregation-enriched-2320-426.dump.sha256) | 2,320 | [Step 426 metadata](426_metadata.md): 6 edition labels; graph unchanged. |
| [Step 427](../dump/agregation-enriched-2320-427.dump) · [SHA-256](../dump/agregation-enriched-2320-427.dump.sha256) | 2,320 | [Step 427 metadata](427_metadata.md): 4 edition labels; graph unchanged. |
| [Step 428](../dump/agregation-enriched-2320-428.dump) · [SHA-256](../dump/agregation-enriched-2320-428.dump.sha256) | 2,320 | [Step 428 metadata](428_metadata.md): 6 edition labels; graph unchanged. |
| [Step 429](../dump/agregation-enriched-2320-429.dump) · [SHA-256](../dump/agregation-enriched-2320-429.dump.sha256) | 2,320 | [Step 429 metadata](429_metadata.md): 3 publication years and 4 edition labels; graph unchanged. |
| [Step 430](../dump/agregation-enriched-2320-430.dump) · [SHA-256](../dump/agregation-enriched-2320-430.dump.sha256) | 2,320 | [Step 430 metadata](430_metadata.md): 5 edition labels; graph unchanged. |
| [Step 431](../dump/agregation-enriched-2320-431.dump) · [SHA-256](../dump/agregation-enriched-2320-431.dump.sha256) | 2,320 | [Step 431 metadata](431_metadata.md): 4 edition labels; graph unchanged. |
| [Step 432](../dump/agregation-enriched-2320-432.dump) · [SHA-256](../dump/agregation-enriched-2320-432.dump.sha256) | 2,320 | [Step 432 metadata](432_metadata.md): 8 edition labels; graph unchanged. |
| [Step 433](../dump/agregation-enriched-2320-433.dump) · [SHA-256](../dump/agregation-enriched-2320-433.dump.sha256) | 2,320 | [Step 433 metadata](433_metadata.md): 6 edition labels; graph unchanged. |
| [Step 434](../dump/agregation-enriched-2320-434.dump) · [SHA-256](../dump/agregation-enriched-2320-434.dump.sha256) | 2,320 | [Step 434 metadata](434_metadata.md): 8 edition labels; graph unchanged. |
| [Step 435](../dump/agregation-enriched-2320-435.dump) · [SHA-256](../dump/agregation-enriched-2320-435.dump.sha256) | 2,320 | [Step 435 metadata](435_metadata.md): 12 edition labels; graph unchanged. |
| [Step 436](../dump/agregation-enriched-2320-436.dump) · [SHA-256](../dump/agregation-enriched-2320-436.dump.sha256) | 2,320 | [Step 436 metadata](436_metadata.md): 9 edition labels; graph unchanged. |
| [Step 437](../dump/agregation-enriched-2320-437.dump) · [SHA-256](../dump/agregation-enriched-2320-437.dump.sha256) | 2,320 | [Step 437 metadata](437_metadata.md): 14 edition labels; graph unchanged. |
| [Current catalogue](../dump/agregation-enriched-2320-438.dump) · [SHA-256](../dump/agregation-enriched-2320-438.dump.sha256) | 2,320 | [Step 438 metadata](438_metadata.md): 16 edition labels; graph unchanged. |

Use the [README restore procedure](../README.md#restore-the-enriched-catalogue) for step 438. Expect 2,320 records, 3,092 import rows, 3,221 citations, 564 inventory rows, 1,236 copies, 1,222 authors and 3,884 credits. The [graph test](../scripts/tests/338_dependency_cycles.sql) checks all 107 dependencies, the study order and cycle protection.

## Rebuild step 438 from step 437

Run the [publication test and export driver](../scripts/bash/restore_438_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55556 free and a new directory. It restores 437, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/438_execution.md) and [metadata log](../logs/metadata/438_metadata_execution.md).

```sh
bash scripts/bash/restore_438_publish_test.sh /usr/lib/postgresql/17/bin ../test438
```

## Rebuild step 437 from step 436

Run the [publication test and export driver](../scripts/bash/restore_437_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55555 free and a new directory. It restores 436, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/437_execution.md) and [metadata log](../logs/metadata/437_metadata_execution.md).

```sh
bash scripts/bash/restore_437_publish_test.sh /usr/lib/postgresql/17/bin ../test437
```

## Rebuild step 436 from step 435

Run the [publication test and export driver](../scripts/bash/restore_436_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55554 free and a new directory. It restores 435, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/436_execution.md) and [metadata log](../logs/metadata/436_metadata_execution.md).

```sh
bash scripts/bash/restore_436_publish_test.sh /usr/lib/postgresql/17/bin ../test436
```

## Rebuild step 435 from step 434

Run the [publication test and export driver](../scripts/bash/restore_435_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55553 free and a new directory. It restores 434, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/435_execution.md) and [metadata log](../logs/metadata/435_metadata_execution.md).

```sh
bash scripts/bash/restore_435_publish_test.sh /usr/lib/postgresql/17/bin ../test435
```

## Rebuild step 434 from step 433

Run the [publication test and export driver](../scripts/bash/restore_434_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55552 free and a new directory. It restores 433, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/434_execution.md) and [metadata log](../logs/metadata/434_metadata_execution.md).

```sh
bash scripts/bash/restore_434_publish_test.sh /usr/lib/postgresql/17/bin ../test434
```

## Rebuild step 433 from step 432

Run the [publication test and export driver](../scripts/bash/restore_433_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55551 free and a new directory. It restores 432, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/433_execution.md) and [metadata log](../logs/metadata/433_metadata_execution.md).

```sh
bash scripts/bash/restore_433_publish_test.sh /usr/lib/postgresql/17/bin ../test433
```

## Rebuild step 432 from step 431

Run the [publication test and export driver](../scripts/bash/restore_432_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55550 free and a new directory. It restores 431, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/432_execution.md) and [metadata log](../logs/metadata/432_metadata_execution.md).

```sh
bash scripts/bash/restore_432_publish_test.sh /usr/lib/postgresql/17/bin ../test432
```

## Rebuild step 431 from step 430

Run the [publication test and export driver](../scripts/bash/restore_431_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55549 free and a new directory. It restores 430, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/431_execution.md) and [metadata log](../logs/metadata/431_metadata_execution.md).

```sh
bash scripts/bash/restore_431_publish_test.sh /usr/lib/postgresql/17/bin ../test431
```

## Rebuild step 430 from step 429

Run the [publication test and export driver](../scripts/bash/restore_430_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55548 free and a new directory. It restores 429, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/430_execution.md) and [metadata log](../logs/metadata/430_metadata_execution.md).

```sh
bash scripts/bash/restore_430_publish_test.sh /usr/lib/postgresql/17/bin ../test430
```

## Rebuild step 429 from step 428

Run the [publication test and export driver](../scripts/bash/restore_429_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55547 free and a new directory. It restores 428, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/429_execution.md) and [metadata log](../logs/metadata/429_metadata_execution.md).

```sh
bash scripts/bash/restore_429_publish_test.sh /usr/lib/postgresql/17/bin ../test429
```

## Rebuild step 428 from step 427

Run the [publication test and export driver](../scripts/bash/restore_428_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55546 free and a new directory. It restores 427, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/428_execution.md) and [metadata log](../logs/metadata/428_metadata_execution.md).

```sh
bash scripts/bash/restore_428_publish_test.sh /usr/lib/postgresql/17/bin ../test428
```

## Rebuild step 427 from step 426

Run the [publication test and export driver](../scripts/bash/restore_427_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55545 free and a new directory. It restores 426, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/427_execution.md) and [metadata log](../logs/metadata/427_metadata_execution.md).

```sh
bash scripts/bash/restore_427_publish_test.sh /usr/lib/postgresql/17/bin ../test427
```

## Rebuild step 426 from step 425

Run the [publication test and export driver](../scripts/bash/restore_426_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55544 free and a new directory. It restores 425, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/426_execution.md) and [metadata log](../logs/metadata/426_metadata_execution.md).

```sh
bash scripts/bash/restore_426_publish_test.sh /usr/lib/postgresql/17/bin ../test426
```

## Rebuild step 425 from step 424

Run the [publication test and export driver](../scripts/bash/restore_425_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55543 free and a new directory. It restores 424, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/425_execution.md) and [metadata log](../logs/metadata/425_metadata_execution.md).

```sh
bash scripts/bash/restore_425_publish_test.sh /usr/lib/postgresql/17/bin ../test425
```

## Rebuild step 424 from step 423

Run the [publication test and export driver](../scripts/bash/restore_424_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55542 free and a new directory. It restores 423, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/424_execution.md) and [metadata log](../logs/metadata/424_metadata_execution.md).

```sh
bash scripts/bash/restore_424_publish_test.sh /usr/lib/postgresql/17/bin ../test424
```

## Rebuild step 423 from step 422

Run the [publication test and export driver](../scripts/bash/restore_423_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55541 free and a new directory. It restores 422, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/423_execution.md) and [metadata log](../logs/metadata/423_metadata_execution.md).

```sh
bash scripts/bash/restore_423_publish_test.sh /usr/lib/postgresql/17/bin ../test423
```

## Rebuild step 422 from step 421

Run the [publication test and export driver](../scripts/bash/restore_422_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55540 free and a new directory. It restores 421, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/422_execution.md) and [metadata log](../logs/metadata/422_metadata_execution.md).

```sh
bash scripts/bash/restore_422_publish_test.sh /usr/lib/postgresql/17/bin ../test422
```

## Rebuild step 421 from step 420

Run the [publication test and export driver](../scripts/bash/restore_421_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55539 free and a new directory. It restores 420, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/421_execution.md) and [metadata log](../logs/metadata/421_metadata_execution.md).

```sh
bash scripts/bash/restore_421_publish_test.sh /usr/lib/postgresql/17/bin ../test421
```

## Rebuild step 420 from step 419

Run the [publication test and export driver](../scripts/bash/restore_420_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55538 free and a new directory. It restores 419, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/420_execution.md) and [metadata log](../logs/metadata/420_metadata_execution.md).

```sh
bash scripts/bash/restore_420_publish_test.sh /usr/lib/postgresql/17/bin ../test420
```

## Rebuild step 419 from step 418

Run the [publication test and export driver](../scripts/bash/restore_419_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55537 free and a new directory. It restores 418, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/419_execution.md) and [metadata log](../logs/metadata/419_metadata_execution.md).

```sh
bash scripts/bash/restore_419_publish_test.sh /usr/lib/postgresql/17/bin ../test419
```

## Rebuild step 418 from step 417

Run the [publication test and export driver](../scripts/bash/restore_418_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55536 free and a new directory. It restores 417, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/418_execution.md) and [metadata log](../logs/metadata/418_metadata_execution.md).

```sh
bash scripts/bash/restore_418_publish_test.sh /usr/lib/postgresql/17/bin ../test418
```

## Rebuild step 417 from step 416

Run the [publication test and export driver](../scripts/bash/restore_417_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55535 free and a new directory. It restores 416, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/417_execution.md) and [metadata log](../logs/metadata/417_metadata_execution.md).

```sh
bash scripts/bash/restore_417_publish_test.sh /usr/lib/postgresql/17/bin ../test417
```

## Rebuild step 416 from step 415

Run the [publication test and export driver](../scripts/bash/restore_416_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55534 free and a new directory. It restores 415, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/416_execution.md) and [metadata log](../logs/metadata/416_metadata_execution.md).

```sh
bash scripts/bash/restore_416_publish_test.sh /usr/lib/postgresql/17/bin ../test416
```

## Rebuild step 415 from step 414

Run the [publication test and export driver](../scripts/bash/restore_415_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55533 free and a new directory. It restores 414, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/415_execution.md) and [metadata log](../logs/metadata/415_metadata_execution.md).

```sh
bash scripts/bash/restore_415_publish_test.sh /usr/lib/postgresql/17/bin ../test415
```

## Rebuild step 414 from step 413

Run the [publication test and export driver](../scripts/bash/restore_414_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55532 free and a new directory. It restores 413, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/414_execution.md) and [metadata log](../logs/metadata/414_metadata_execution.md).

```sh
bash scripts/bash/restore_414_publish_test.sh /usr/lib/postgresql/17/bin ../test414
```

## Rebuild step 413 from step 412

Run the [publication test and export driver](../scripts/bash/restore_413_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55531 free and a new directory. It restores 412, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/413_execution.md) and [metadata log](../logs/metadata/413_metadata_execution.md).

```sh
bash scripts/bash/restore_413_publish_test.sh /usr/lib/postgresql/17/bin ../test413
```

## Rebuild step 412 from step 411

Run the [publication test and export driver](../scripts/bash/restore_412_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55530 free and a new directory. It restores 411, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/412_execution.md) and [metadata log](../logs/metadata/412_metadata_execution.md).

```sh
bash scripts/bash/restore_412_publish_test.sh /usr/lib/postgresql/17/bin ../test412
```

## Rebuild step 411 from step 410

Run the [publication test and export driver](../scripts/bash/restore_411_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55529 free and a new directory. It restores 410, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/411_execution.md) and [metadata log](../logs/metadata/411_metadata_execution.md).

```sh
bash scripts/bash/restore_411_publish_test.sh /usr/lib/postgresql/17/bin ../test411
```

## Rebuild step 410 from step 409

Run the [publication test and export driver](../scripts/bash/restore_410_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55528 free and a new directory. It restores 409, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/410_execution.md) and [metadata log](../logs/metadata/410_metadata_execution.md).

```sh
bash scripts/bash/restore_410_publish_test.sh /usr/lib/postgresql/17/bin ../test410
```

## Rebuild step 409 from step 408

Run the [publication test and export driver](../scripts/bash/restore_409_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55527 free and a new directory. It restores 408, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/409_execution.md) and [metadata log](../logs/metadata/409_metadata_execution.md).

```sh
bash scripts/bash/restore_409_publish_test.sh /usr/lib/postgresql/17/bin ../test409
```

## Rebuild step 408 from step 407

Run the [publication test and export driver](../scripts/bash/restore_408_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55526 free and a new directory. It restores 407, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/408_execution.md) and [metadata log](../logs/metadata/408_metadata_execution.md).

```sh
bash scripts/bash/restore_408_publish_test.sh /usr/lib/postgresql/17/bin ../test408
```

## Rebuild step 407 from step 406

Run the [publication test and export driver](../scripts/bash/restore_407_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55525 free and a new directory. It restores 406, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/407_execution.md) and [metadata log](../logs/metadata/407_metadata_execution.md).

```sh
bash scripts/bash/restore_407_publish_test.sh /usr/lib/postgresql/17/bin ../test407
```

## Rebuild step 406 from step 405

Run the [publication test and export driver](../scripts/bash/restore_406_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55524 free and a new directory. It restores 405, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/406_execution.md) and [metadata log](../logs/metadata/406_metadata_execution.md).

```sh
bash scripts/bash/restore_406_publish_test.sh /usr/lib/postgresql/17/bin ../test406
```

## Rebuild step 405 from step 404

Run the [publication test and export driver](../scripts/bash/restore_405_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55523 free and a new directory. It restores 404, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/405_execution.md) and [metadata log](../logs/metadata/405_metadata_execution.md).

```sh
bash scripts/bash/restore_405_publish_test.sh /usr/lib/postgresql/17/bin ../test405
```

## Rebuild step 404 from step 403

Run the [publication test and export driver](../scripts/bash/restore_404_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55522 free and a new directory. It restores 403, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/404_execution.md) and [metadata log](../logs/metadata/404_metadata_execution.md).

```sh
bash scripts/bash/restore_404_publish_test.sh /usr/lib/postgresql/17/bin ../test404
```

## Rebuild step 403 from step 402

Run the [publication test and export driver](../scripts/bash/restore_403_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55521 free and a new directory. It restores 402, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/403_execution.md) and [metadata log](../logs/metadata/403_metadata_execution.md).

```sh
bash scripts/bash/restore_403_publish_test.sh /usr/lib/postgresql/17/bin ../test403
```

## Rebuild step 402 from step 401

Run the [publication test and export driver](../scripts/bash/restore_402_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55520 free and a new directory. It restores 401, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/402_execution.md) and [metadata log](../logs/metadata/402_metadata_execution.md).

```sh
bash scripts/bash/restore_402_publish_test.sh /usr/lib/postgresql/17/bin ../test402
```

## Rebuild step 401 from step 400

Run the [publication test and export driver](../scripts/bash/restore_401_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55519 free and a new directory. It restores 400, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/401_execution.md) and [metadata log](../logs/metadata/401_metadata_execution.md).

```sh
bash scripts/bash/restore_401_publish_test.sh /usr/lib/postgresql/17/bin ../test401
```

## Rebuild step 400 from step 399

Run the [publication test and export driver](../scripts/bash/restore_400_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55518 free and a new directory. It restores 399, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/400_execution.md) and [metadata log](../logs/metadata/400_metadata_execution.md).

```sh
bash scripts/bash/restore_400_publish_test.sh /usr/lib/postgresql/17/bin ../test400
```

## Rebuild step 399 from step 398

Run the [publication test and export driver](../scripts/bash/restore_399_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55517 free and a new directory. It restores 398, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/399_execution.md) and [metadata log](../logs/metadata/399_metadata_execution.md).

```sh
bash scripts/bash/restore_399_publish_test.sh /usr/lib/postgresql/17/bin ../test399
```

## Rebuild step 398 from step 397

Run the [publication test and export driver](../scripts/bash/restore_398_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55516 free and a new directory. It restores 397, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/398_execution.md) and [metadata log](../logs/metadata/398_metadata_execution.md).

```sh
bash scripts/bash/restore_398_publish_test.sh /usr/lib/postgresql/17/bin ../test398
```

## Rebuild step 397 from step 396

Run the [publication test and export driver](../scripts/bash/restore_397_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55515 free and a new directory. It restores 396, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/397_execution.md) and [metadata log](../logs/metadata/397_metadata_execution.md).

```sh
bash scripts/bash/restore_397_publish_test.sh /usr/lib/postgresql/17/bin ../test397
```

## Rebuild step 396 from step 395

Run the [publication test and export driver](../scripts/bash/restore_396_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55514 free and a new directory. It restores 395, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/396_execution.md) and [metadata log](../logs/metadata/396_metadata_execution.md).

```sh
bash scripts/bash/restore_396_publish_test.sh /usr/lib/postgresql/17/bin ../test396
```

## Rebuild step 395 from step 394

Run the [publication test and export driver](../scripts/bash/restore_395_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55513 free and a new directory. It restores 394, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/395_execution.md) and [metadata log](../logs/metadata/395_metadata_execution.md).

```sh
bash scripts/bash/restore_395_publish_test.sh /usr/lib/postgresql/17/bin ../test395
```

## Rebuild step 394 from step 393

Run the [publication test and export driver](../scripts/bash/restore_394_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55512 free and a new directory. It restores 393, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/394_execution.md) and [metadata log](../logs/metadata/394_metadata_execution.md).

```sh
bash scripts/bash/restore_394_publish_test.sh /usr/lib/postgresql/17/bin ../test394
```

## Rebuild step 393 from step 392

Run the [publication test and export driver](../scripts/bash/restore_393_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55511 free and a new directory. It restores 392, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/393_execution.md) and [metadata log](../logs/metadata/393_metadata_execution.md).

```sh
bash scripts/bash/restore_393_publish_test.sh /usr/lib/postgresql/17/bin ../test393
```

## Rebuild step 392 from step 391

Run the [publication test and export driver](../scripts/bash/restore_392_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55510 free and a new directory. It restores 391, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/392_execution.md) and [metadata log](../logs/metadata/392_metadata_execution.md).

```sh
bash scripts/bash/restore_392_publish_test.sh /usr/lib/postgresql/17/bin ../test392
```

## Rebuild step 391 from step 390

Run the [publication test and export driver](../scripts/bash/restore_391_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55509 free and a new directory. It restores 390, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/391_execution.md) and [metadata log](../logs/metadata/391_metadata_execution.md).

```sh
bash scripts/bash/restore_391_publish_test.sh /usr/lib/postgresql/17/bin ../test391
```

## Rebuild step 390 from step 389

Run the [publication test and export driver](../scripts/bash/restore_390_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55508 free and a new directory. It restores 389, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/390_execution.md) and [metadata log](../logs/metadata/390_metadata_execution.md).

```sh
bash scripts/bash/restore_390_publish_test.sh /usr/lib/postgresql/17/bin ../test390
```

## Rebuild step 389 from step 388

Run the [publication test and export driver](../scripts/bash/restore_389_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55507 free and a new directory. It restores 388, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/389_execution.md) and [metadata log](../logs/metadata/389_metadata_execution.md).

```sh
bash scripts/bash/restore_389_publish_test.sh /usr/lib/postgresql/17/bin ../test389
```

## Rebuild step 388 from step 387

Run the [publication test and export driver](../scripts/bash/restore_388_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55506 free and a new directory. It restores 387, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/388_execution.md) and [metadata log](../logs/metadata/388_metadata_execution.md).

```sh
bash scripts/bash/restore_388_publish_test.sh /usr/lib/postgresql/17/bin ../test388
```

## Rebuild step 387 from step 386

Run the [publication test and export driver](../scripts/bash/restore_387_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55505 free and a new directory. It restores 386, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/387_execution.md) and [metadata log](../logs/metadata/387_metadata_execution.md).

```sh
bash scripts/bash/restore_387_publish_test.sh /usr/lib/postgresql/17/bin ../test387
```

## Rebuild step 386 from step 384

Run the [publication test and export driver](../scripts/bash/restore_386_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55504 free and a new directory. It restores 384, checks all 23 baseline fingerprints, previews and applies the date and edition lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/386_execution.md) and [metadata log](../logs/metadata/386_metadata_execution.md).

```sh
bash scripts/bash/restore_386_publish_test.sh /usr/lib/postgresql/17/bin ../test386
```

## Rebuild step 384 from step 383

Run the [publication test and export driver](../scripts/bash/restore_384_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55502 free and a new directory. It restores 383, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/384_execution.md) and [metadata log](../logs/metadata/384_metadata_execution.md).

```sh
bash scripts/bash/restore_384_publish_test.sh /usr/lib/postgresql/17/bin ../test384
```

## Rebuild step 383 from step 382

Run the [publication test and export driver](../scripts/bash/restore_383_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55501 free and a new directory. It restores 382, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/383_execution.md) and [metadata log](../logs/metadata/383_metadata_execution.md).

```sh
bash scripts/bash/restore_383_publish_test.sh /usr/lib/postgresql/17/bin ../test383
```

## Rebuild step 382 from step 381

Run the [publication test and export driver](../scripts/bash/restore_382_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55500 free and a new directory. It restores 381, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/382_execution.md) and [metadata log](../logs/metadata/382_metadata_execution.md).

```sh
bash scripts/bash/restore_382_publish_test.sh /usr/lib/postgresql/17/bin ../test382
```

## Rebuild step 381 from step 380

Run the [publication test and export driver](../scripts/bash/restore_381_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55499 free and a new directory. It restores 380, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/381_execution.md) and [metadata log](../logs/metadata/381_metadata_execution.md).

```sh
bash scripts/bash/restore_381_publish_test.sh /usr/lib/postgresql/17/bin ../test381
```

## Rebuild step 380 from step 379

Run the [publication test and export driver](../scripts/bash/restore_380_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55498 free and a new directory. It restores 379, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/380_execution.md) and [metadata log](../logs/metadata/380_metadata_execution.md).

```sh
bash scripts/bash/restore_380_publish_test.sh /usr/lib/postgresql/17/bin ../test380
```

## Rebuild step 379 from step 378

Run the [publication test and export driver](../scripts/bash/restore_379_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55497 free and a new directory. It restores 378, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/379_execution.md) and [metadata log](../logs/metadata/379_metadata_execution.md).

```sh
bash scripts/bash/restore_379_publish_test.sh /usr/lib/postgresql/17/bin ../test379
```

## Rebuild step 378 from step 377

Run the [publication test and export driver](../scripts/bash/restore_378_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55496 free and a new directory. It restores 377, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/378_execution.md) and [metadata log](../logs/metadata/378_metadata_execution.md).

```sh
bash scripts/bash/restore_378_publish_test.sh /usr/lib/postgresql/17/bin ../test378
```

## Rebuild step 377 from step 376

Run the [publication test and export driver](../scripts/bash/restore_377_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55495 free and a new directory. It restores 376, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/377_execution.md) and [metadata log](../logs/metadata/377_metadata_execution.md).

```sh
bash scripts/bash/restore_377_publish_test.sh /usr/lib/postgresql/17/bin ../test377
```

## Rebuild step 376 from step 375

Run the [publication test and export driver](../scripts/bash/restore_376_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55494 free and a new directory. It restores 375, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/376_execution.md) and [metadata log](../logs/metadata/376_metadata_execution.md).

```sh
bash scripts/bash/restore_376_publish_test.sh /usr/lib/postgresql/17/bin ../test376
```

## Rebuild step 375 from step 374

Run the [publication test and export driver](../scripts/bash/restore_375_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55493 free and a new directory. It restores 374, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/375_execution.md) and [metadata log](../logs/metadata/375_metadata_execution.md).

```sh
bash scripts/bash/restore_375_publish_test.sh /usr/lib/postgresql/17/bin ../test375
```

## Rebuild step 374 from step 373

Run the [publication test and export driver](../scripts/bash/restore_374_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55492 free and a new directory. It restores 373, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/374_execution.md) and [metadata log](../logs/metadata/374_metadata_execution.md).

```sh
bash scripts/bash/restore_374_publish_test.sh /usr/lib/postgresql/17/bin ../test374
```

## Rebuild step 373 from step 372

Run the [publication test and export driver](../scripts/bash/restore_373_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55491 free and a new directory. It restores 372, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/373_execution.md) and [metadata log](../logs/metadata/373_metadata_execution.md).

```sh
bash scripts/bash/restore_373_publish_test.sh /usr/lib/postgresql/17/bin ../test373
```

## Rebuild step 372 from step 371

Run the [publication test and export driver](../scripts/bash/restore_372_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55490 free and a new directory. It restores 371, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/372_execution.md) and [metadata log](../logs/metadata/372_metadata_execution.md).

```sh
bash scripts/bash/restore_372_publish_test.sh /usr/lib/postgresql/17/bin ../test372
```

## Rebuild step 371 from step 370

Run the [publication test and export driver](../scripts/bash/restore_371_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55489 free and a new directory. It restores 370, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/371_execution.md) and [metadata log](../logs/metadata/371_metadata_execution.md).

```sh
bash scripts/bash/restore_371_publish_test.sh /usr/lib/postgresql/17/bin ../test371
```

## Rebuild step 370 from step 369

Run the [publication test and export driver](../scripts/bash/restore_370_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55488 free and a new directory. It restores 369, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/370_execution.md) and [metadata log](../logs/metadata/370_metadata_execution.md).

```sh
bash scripts/bash/restore_370_publish_test.sh /usr/lib/postgresql/17/bin ../test370
```

## Rebuild step 369 from step 368

Run the [publication test and export driver](../scripts/bash/restore_369_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55487 free and a new directory. It restores 368, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/369_execution.md) and [metadata log](../logs/metadata/369_metadata_execution.md).

```sh
bash scripts/bash/restore_369_publish_test.sh /usr/lib/postgresql/17/bin ../test369
```

## Rebuild step 368 from step 366

Run the [publication test and export driver](../scripts/bash/restore_368_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55486 free and a new directory. It restores 366, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/368_execution.md) and [metadata log](../logs/metadata/368_metadata_execution.md).

```sh
bash scripts/bash/restore_368_publish_test.sh /usr/lib/postgresql/17/bin ../test368
```

## Rebuild step 366 from step 365

Run the [publication test and export driver](../scripts/bash/restore_366_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55485 free and a new directory. It restores 365, checks all 23 baseline fingerprints, previews and applies the ISBN lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/366_execution.md) and [metadata log](../logs/metadata/366_metadata_execution.md).

```sh
bash scripts/bash/restore_366_publish_test.sh /usr/lib/postgresql/17/bin ../test366
```

## Rebuild step 341 from step 340

Run the [publication test and export driver](../scripts/bash/restore_341_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55462 free and a new directory. It restores 340, checks all 23 baseline fingerprints, previews and applies the metadata lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/341_execution.md) and [metadata log](../logs/metadata/341_metadata_execution.md).

```sh
bash scripts/bash/restore_341_publish_test.sh /usr/lib/postgresql/17/bin ../test341
```

## Rebuild step 340 from step 339

Run the [publication test and export driver](../scripts/bash/restore_340_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55461 free and a new directory. It restores 339, checks all 23 baseline fingerprints, previews and applies the metadata lot, checks 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/340_execution.md) and [metadata log](../logs/metadata/340_metadata_execution.md).

```bash
bash scripts/bash/restore_340_publish_test.sh /usr/lib/postgresql/17/bin ../test340
```

## Rebuild step 339 from step 338

Run the [publication test and export driver](../scripts/bash/restore_339_publish_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55460 free and a new directory. It restores 338, checks all 23 baseline fingerprints, previews and applies the metadata lot, checks the 21 protected fingerprints including every dependency and all unaffected catalogue fields, reverses and replays the lot, and restores the new archive independently. See the [publication log](../logs/metadata/339_execution.md) and [metadata log](../logs/metadata/339_metadata_execution.md).

```bash
bash scripts/bash/restore_339_publish_test.sh /usr/lib/postgresql/17/bin ../test339
```

## Rebuild step 338 from step 337

Run the [combined test and export driver](../scripts/bash/restore_338_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55459 free and a new directory. It restores 337, checks all 23 baseline fingerprints, previews and applies the metadata lot before the graph lot, checks the 20 protected fingerprints and every unaffected catalogue field, reverses and replays both lots, and restores the new archive independently. See the [combined log](../logs/metadata/338_execution.md), [metadata log](../logs/metadata/338_metadata_execution.md) and [graph log](../logs/metadata/338_graph_execution.md).

```bash
bash scripts/bash/restore_338_test.sh /usr/lib/postgresql/17/bin ../test338
```

## Rebuild step 337 from step 336

Run the [combined test and export driver](../scripts/bash/restore_337_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55458 free and a new directory. It restores 336, checks all 23 baseline fingerprints, previews and applies the subject lot before the graph lot, checks the 20 protected fingerprints and every unaffected catalogue field, reverses and replays both lots, and restores the new archive independently. See the [combined log](../logs/metadata/337_execution.md), [subject log](../logs/metadata/337_subjects_execution.md) and [graph log](../logs/metadata/337_graph_execution.md).

```bash
bash scripts/bash/restore_337_test.sh /usr/lib/postgresql/17/bin ../test337
```

## Rebuild step 336 from step 335

Run the [combined test and export driver](../scripts/bash/restore_336_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55457 free and a new directory. It restores 335, checks all 23 baseline fingerprints, previews and applies the subject lot before the graph lot, checks the 20 protected fingerprints and every unaffected catalogue field, reverses and replays both lots, and restores the new archive independently. See the [combined log](../logs/metadata/336_execution.md), [subject log](../logs/metadata/336_subjects_execution.md) and [graph log](../logs/metadata/336_graph_execution.md).

```bash
bash scripts/bash/restore_336_test.sh /usr/lib/postgresql/17/bin ../test336
```

## Rebuild step 335 from step 334

Run the [combined test and export driver](../scripts/bash/restore_335_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55456 free and a new directory. It restores 334, checks all 23 baseline fingerprints, previews and applies the subject lot before the graph lot, checks the 20 protected fingerprints and every unaffected catalogue field, reverses and replays both lots, and restores the new archive independently. See the [combined log](../logs/metadata/335_execution.md), [subject log](../logs/metadata/335_subjects_execution.md) and [graph log](../logs/metadata/335_graph_execution.md).

```bash
bash scripts/bash/restore_335_test.sh /usr/lib/postgresql/17/bin ../test335
```

## Rebuild step 334 from step 333

Run the [combined test and export driver](../scripts/bash/restore_334_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55455 free and a new directory. It restores 333, verifies its 23 fingerprints, previews and applies the subject lot before the graph lot, checks the 20 protected fingerprints and every unaffected catalogue field, reverses and replays both lots, and restores the new archive independently. See the [combined log](../logs/metadata/334_execution.md), [subject log](../logs/metadata/334_subjects_execution.md) and [graph log](../logs/metadata/334_graph_execution.md).

```bash
bash scripts/bash/restore_334_test.sh /usr/lib/postgresql/17/bin ../test334
```

## Rebuild step 333 from step 332

Run the [combined test and export driver](../scripts/bash/restore_333_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55455 free and a new directory. It restores 332, verifies its 23 fingerprints, previews and applies the subject lot before the graph lot, checks the 20 protected fingerprints and every unaffected catalogue field, reverses and replays both lots, and restores the new archive independently. See the [combined log](../logs/metadata/333_execution.md), [subject log](../logs/metadata/333_subjects_execution.md) and [graph log](../logs/metadata/333_graph_execution.md).

```bash
bash scripts/bash/restore_333_test.sh /usr/lib/postgresql/17/bin ../test333
```

## Rebuild step 332 from step 331

Run the [combined test and export driver](../scripts/bash/restore_332_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55455 free and a new directory. It restores 331, validates its 23 fingerprints, previews and applies the subject lot before the graph lot, checks the 20 protected fingerprints and every unaffected catalogue field, reverses and replays both lots, and restores the new archive independently. See the [combined log](../logs/metadata/332_execution.md), [subject log](../logs/metadata/332_subjects_execution.md) and [graph log](../logs/metadata/332_graph_execution.md).

```bash
bash scripts/bash/restore_332_test.sh /usr/lib/postgresql/17/bin ../test332
```

## Rebuild step 331 from step 330

Run the [test and export driver](../scripts/bash/restore_331_test.sh) from the root with PostgreSQL 17, Bash, GNU tools, locale C.utf8, port 55452 free and a new directory. It restores 330, checks all 23 baseline fingerprints, previews and applies the 70 decisions, checks every remaining catalogue field, rejects conflicting updates, undoes and replays the migration, then restores the exported 331 and checks all 23 fingerprints. See the [execution log](../logs/metadata/331_execution.md).

```bash
bash scripts/bash/restore_331_test.sh /usr/lib/postgresql/17/bin ../test331
```

The final duplicate audit flagged nine pairs: seven print/digital pairs and two others were kept separate after review. No flagged pair awaits a decision. Different titles or credits can still hide duplicates, and some edition, printing and ISBN details remain unverified. These metadata questions do not reopen the nine merge decisions. See the [final status report](../data/review/deduplication-status-2026-12-20.md), [decision register](../data/review/holds-after-dantzer.md), and [edition and evidence notes](../data/review/duplicate_edition_holds.md).

## Rebuild step 330 from step 329

Run from the root as an unprivileged user with PostgreSQL 17, Bash, GNU tools, Python 3, locale C.utf8, port 55450 free and a new output directory.

```bash
bash scripts/bash/export_metadata_checkpoint_330.sh /usr/lib/postgresql/17/bin ../export330
```

The [driver](../scripts/bash/restore_330_test.sh) restores the verified 329 dump and applies 330 once before any test writes. It checks the SHA-256 of each archive independently. It restores the new dump and the published copy to separate databases, checks the 23 fingerprints, verifies the sources and graph, then undoes 330 on those copies and compares all 23 fingerprints with 329. Independent exports can have different SHA-256 digests. [Export log](../logs/metadata/330_export_WR8rgEhO.md) · [Independent replay](../logs/metadata/330_export_UJNKS6fT.md).

### Verify the public catalogue

After running the explorer's `scripts/project-release.sh` against this release and passing its tests, supply the explorer checkout as the argument below. The check reads both production domains over HTTPS, verifies their deployed commit and manifest, and compares the SHA-256 digests of the served catalogue and graph with the tested projections.

```bash
python3 -B scripts/review/verify_330_live.py ../explorer
```

## Restore step 329

To replay the migration manually, start with the previous archive and use a new database name.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2320-329.dump.sha256) &&
createdb -T template0 agregation_enriched_329 &&
pg_restore -1 --no-owner --no-acl -d agregation_enriched_329 dump/agregation-enriched-2320-329.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_329 -f sql/diagnostics/verify_329_catalogue.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_329 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2320-329.fingerprints.txt -
```

## Rebuild step 329 from step 326

Follow the [329 instructions](329_candidates.md#reproduire-et-annuler) with PostgreSQL 17 on port 55449. The exporter applies 327, 328 and 329 to a verified 326 restore, then checks the new archive and the published copy independently.

## Restore and verify step 327

Use a new local database on PostgreSQL 17. The archive already includes migration 327. The graph test checks 32 edges, 80 reachable pairs, a maximum depth of 6 and cycle protection. It rolls back its test writes.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2316-327.dump.sha256) &&
createdb -T template0 agregation_enriched_327 &&
pg_restore -1 --no-owner --no-acl -d agregation_enriched_327 dump/agregation-enriched-2316-327.dump &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_327 \
  -f sql/10_validate_database.sql -f sql/diagnostics/audit_metadata_final_checkpoint.sql \
  -f scripts/tests/327_dependency_cycles.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_327 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2316-327.fingerprints.txt -
```

To rebuild from 326, use an unprivileged account, free port 55447 and a new output directory. The exporter applies 327 once in a fresh cluster. It checks the graph and undo on separate restores of both the new and published dumps. Independent dumps can have different SHA-256 values. All 23 fingerprints must match.

```bash
bash scripts/bash/export_metadata_checkpoint_327.sh /usr/lib/postgresql/17/bin ../export327
```

The [historical manifest](../dump/catalogue-327.json) pins the commit containing the archive. From a full checkout, run `python3 -B scripts/review/catalogue_manifest.py --checkpoint 327` to print it. Automatic synchronization reads [the latest manifest](../catalogue-latest.json), which continues to select the highest complete checkpoint.

## Publish from main

[PR #2](https://github.com/arm-x64/agregation-bibliography/pull/2) grouped 53 commits
into 12 plus a merge. At the transition, `47fabcf5` on main and `cecf5541` on work
had tree `f1dd26c47688d07f77ac41648c487c1e23f94091`. The two histories diverge
at `75118597`. A three-dot diff includes changes that are already present.
Use a two-tip diff for the content comparison.

| Policy | Consequence |
| --- | --- |
| Keep publishing on work | Existing readers continue to work. Each release needs a second integration into main. |
| Publish on both branches | Concurrent generators can give the same files different source commits and dates. |
| Publish only on main (selected) | One public manifest for sync, staging, promotion and the version dialog. Historical commits stay reachable on work. |

Keep `work` at `cecf5541f55ef061d5806270e51f69f30ef8f5b4`. Its historical workflow
still exists there. Do not dispatch it or push exports there. Keep both histories,
including the original archive commits `672196dd` (327) and `fb4966cf` (330).
For archives through 330 the generator looks up paths at that fixed history tip.
For later releases it uses the latest commit touching the verified triplet on
the checked-out history. A full clone including work is required.

1. Fetch both branches. Start a release branch from current `origin/main`.
   Append the reviewed migration, tests, audit log, documentation and export.
   Give the dump, SHA-256 file and fingerprints a new checkpoint number. Restore
   on clean PostgreSQL 17 and compare counts, fingerprints and graph closure.
   Keep all previous archives and leave `catalogue-latest.json` to the publisher.
2. Commit the triplet before previewing it. Run the checks below. Review the
   candidate checkpoint, SHA-256, book count and source commit. The historical
   comparison must be silent. The isolated test uses a synthetic 331.

   ```sh
   git fetch origin main work
   git rev-list --left-right --count 47fabcf5...cecf5541
   git diff --exit-code 47fabcf5 cecf5541
   git diff --exit-code --no-renames --diff-filter=DMT origin/main HEAD -- dump/
   python3 -B scripts/tests/catalogue_manifest_test.py
   python3 -B scripts/review/catalogue_manifest.py --checkpoint 327 | cmp dump/catalogue-327.json -
   python3 -B scripts/review/catalogue_manifest.py --stdout
   ```

3. Integrate the reviewed changes into main. Check [Publish latest catalogue manifest](https://github.com/arm-x64/agregation-bibliography/actions/workflows/publish-latest-manifest.yml)
   on push, manual dispatch on main or its 15-minute schedule. A normal push
   rejects concurrent changes. After a conflict run again from current main.
   From the updated clean main checkout, verify the final manifest. A squash can
   change the candidate commit. The published commit must contain the triplet.

   ```sh
   python3 -B scripts/review/catalogue_manifest.py --stdout | cmp catalogue-latest.json -
   git diff --exit-code 47fabcf5 HEAD -- dump/catalogue-327.json
   git ls-remote origin refs/heads/work
   ```

4. Wait for [explorer sync](https://github.com/arm-x64/agregation-bibliography-ie/actions/workflows/sync-catalogue.yml).
   Compare both manifests, the staged catalogue and graph, then follow the
   [manual promotion procedure](https://github.com/arm-x64/agregation-bibliography-ie#promote-a-staged-catalogue).
   Verify both domains after promotion. If verification fails, stop promotion.
   Revert faulty tooling with a new commit. Correct published data with a
   higher checkpoint, preserving prior manifests and archives.

[Export log](../logs/metadata/327_export_VjjpwDuj.md) · [Independent replay](../logs/metadata/327_export_YUUaIioe.md) · [Explorer checks](../logs/metadata/327_archive.md)

## Rebuild step 326 from step 325

Use the same prerequisites as below, port 55446 and a new output directory.

```bash
bash scripts/bash/export_metadata_checkpoint_326.sh /usr/lib/postgresql/17/bin ../export326
```

The runner restores 325, applies 326 once, exports before the undo tests and restores the result separately. It also checks the distributed 326 archive when present. Each archive must match its own SHA-256 and all 23 fingerprints. Independent builds have new timestamps. The runner compares the 21 stable fingerprints and all import rows except for the seven new timestamps. See the [verification log](../logs/metadata/326_export_QUmXq7Y2.md).

## Rebuild step 325 from step 324

Use Linux, Bash, GNU coreutils, Git, Python 3.10+, the `C.utf8` locale and PostgreSQL 17 server and client tools. From the repository root, as a non-root user with loopback port 55445 free, choose a **new** output directory.

```bash
bash scripts/bash/export_metadata_checkpoint_325.sh /usr/lib/postgresql/17/bin ../export325
```

The [exporter](../scripts/bash/export_metadata_checkpoint_325.sh) runs the [325 tests](../scripts/bash/restore_325_test.sh) in a private cluster. It verifies the 324 checksum and all 23 fingerprints, previews and applies 325, and compares all 22 non-dependency fingerprints with 324. The dependency fingerprint must match the [reviewed step 325](../logs/metadata/325_execution.md).

It exports the clean graph with `pg_dump -Fc` before undo and persistent fixture edits. It restores the new archive into `restored325` and, when present, the checked-in archive into `published325`. Both restores must match the clean replay on all 23 fingerprints, global validation, stock and source audit, metadata audit and [combined graph tests](../scripts/tests/325_dependency_cycles.sql): 24 exact edges (8 essential, 16 recommended), 68 reachable pairs, maximum depth 6, no cycles. Each archive must match its own SHA-256. A partial published release set fails.

The exporter delivers the dump, basename-relative checksum and [fingerprints](../dump/agregation-enriched-2310-325.fingerprints.txt) only after all nine expected SQL refusals and undo checks pass. The final replay database intentionally contains fixture changes; never export it. Keep the three delivered files together. Rebuilds can differ in archive timestamps and SHA-256; logical reproducibility is checked by matching fingerprints. The per-run log is in [logs/metadata](../logs/metadata/) and private reports and stopped cluster remain under the printed path in `/tmp`.

## Restore step 324 for replay

Use only the historical 324 archive to apply step 325 manually. Follow the connection precautions in the README and use an unused database name.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2310-324.dump.sha256) &&
createdb -T template0 agregation_enriched_324 &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_enriched_324 dump/agregation-enriched-2310-324.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_324 \
  -f sql/diagnostics/verify_324_catalogue.sql \
  -f sql/10_validate_database.sql \
  -f sql/diagnostics/audit_metadata_final_checkpoint.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_324 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2310-324.fingerprints.txt -
```

Then follow [step 325](325_differential_equations.md). Do not apply 325 to the current archive.

## Rebuild step 324 from step 320

Use Linux, Bash, GNU coreutils, Git, the `C.utf8` locale and the PostgreSQL 17 server and client tools. From the repository root, as a non-root user with loopback port 55443 free, choose a **new** output directory.

```bash
bash scripts/bash/export_metadata_checkpoint_324.sh /usr/lib/postgresql/17/bin ../export324
```

The [exporter](../scripts/bash/export_metadata_checkpoint_324.sh) runs the [324 tests](../scripts/bash/restore_324_test.sh) in a private cluster. It checks the 320 checksum and fingerprints, applies steps 321–324 in order and compares the 22 fingerprints outside `dependency` with 320. It captures the clean graph with `pg_dump -Fc` before undo and fixture edits. The final test database contains deliberate changes and is unsuitable for export.

The runner verifies each archive against its own SHA-256 and restores each into an empty database. It restores the new export into `restored324` and the checked-in dump into `published324`. Both must match the clean replay on all 23 fingerprints, global validation and metadata audits. The published fingerprints must also match the reference file in `dump/`. A partial set of release files fails the check. Only an initial build with all three files absent skips the published restore.

The [graph tests](../scripts/tests/324_dependency_cycles.sql) check the same 22 exact rows (8 essential and 14 recommended), 53 reachable pairs, maximum depth 5 and no cycles on both restores. On the replay database the runner checks eleven expected SQL refusals by exit status and diagnostic. All four rollback points must match before delivery.

Keep the dump, basename-relative checksum and [23 fingerprints](../dump/agregation-enriched-2310-324.fingerprints.txt) together. The SHA-256 identifies one archive. Timestamps can change it on rebuild, so compare the fingerprints for logical reproducibility. The exporter writes a separate [per-run audit log](../logs/metadata/) and retains the stopped cluster and reports under the printed private path in `/tmp`.

## Restore step 320 for replay

Only use this historical archive to start with an empty graph. Follow the same connection precautions as in the [README](../README.md#restore-the-enriched-catalogue). The [320 check](../sql/diagnostics/verify_320_catalogue.sql) verifies six updated records and requires zero dependencies.

```bash
set -o pipefail
(cd dump && sha256sum -c agregation-enriched-2310-320.dump.sha256) &&
createdb -T template0 agregation_enriched_320 &&
pg_restore --single-transaction --no-owner --no-acl \
  -d agregation_enriched_320 dump/agregation-enriched-2310-320.dump &&
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_320 \
  -f sql/diagnostics/verify_320_catalogue.sql \
  -f sql/10_validate_database.sql \
  -f sql/diagnostics/audit_metadata_final_checkpoint.sql &&
psql -XqAt -v ON_ERROR_STOP=1 -d agregation_enriched_320 \
  -f sql/diagnostics/reviewed_catalogue_fingerprints.sql |
  cmp dump/agregation-enriched-2310-320.fingerprints.txt -
```

Then follow [321](321_analysis_topology.md), [322](322_algebra.md), [323](323_probability.md), [324](324_numerical_optimization.md) and [325](325_differential_equations.md) in order. Skip steps already included in the restored archive.

## Rebuild the enriched archive from step 213

Run the [export script](../scripts/bash/export_metadata_checkpoint_320.sh) from the repository root as a non-root user on Linux with Bash, GNU coreutils, Git, the `C.utf8` locale, PostgreSQL 17 server and client tools, and port 55439 free on loopback. Supply the PostgreSQL binary directory and a **new** output directory. The script starts and stops its own cluster, retains private working files under the printed path in `/tmp`, and writes a separate [per-run audit log](../logs/metadata/).

```bash
bash scripts/bash/export_metadata_checkpoint_320.sh /usr/lib/postgresql/17/bin ../export320
```

The original `.sql` paths remain the entry points. Run them with `psql -X -v ON_ERROR_STOP=1 -f` or the [standalone runner](../scripts/review/run_standalone_author_review.py) so that relative `\ir` includes resolve. Each preview and commit shares a [batch body](../sql/data/metadata) and ends with an explicit `ROLLBACK` or `COMMIT`. Keep the [shared guards and updates](../sql/data/metadata/shared) with the batch files. To check the expanded SQL against the published step 320 revision, run `python3 scripts/review/metadata_sql.py 8ea2636` in a checkout with that commit available (the original history is preserved on `backup/work-before-logical-squash-20261228`).

1. Verify the step 213 checksum, restore into an empty database and check the [starting state](../sql/diagnostics/verify_213_lelong.sql). Apply steps 214–262 as in the [262 rebuild](../scripts/bash/rebuild_metadata_checkpoint_262.sh).
2. For each step from 263 through 320, run its rollback preview and then its migration. PostgreSQL sequences advance even on rollback. Skipping previews changes author IDs and breaks the [step 287 roster check](../sql/data/287_metadata_linked_documents.sql).
3. Check step 320 and run the [global validation](../sql/10_validate_database.sql), [source and stock audit](../sql/diagnostics/audit_metadata_final_checkpoint.sql) and [metadata audit](../sql/diagnostics/audit_reviewed_metadata.sql). Compare import, citation and inventory fingerprints with 213. Author records and credits legitimately change during enrichment.
4. Compare the rebuilt catalogue against the [23 reference fingerprints](../dump/agregation-enriched-2310-320.fingerprints.txt). Export with `pg_dump -Fc`, restore into a second empty database and repeat the checks. Compare [all public tables, sequences and the book view](../sql/diagnostics/reviewed_catalogue_fingerprints.sql), including author records and credits, across the round trip. Review diagnostic reports in the working directory before publication.
5. The output directory contains the dump and its verified, basename-relative SHA-256 file. A fresh export can have a different archive timestamp and checksum. Keep each dump with its own checksum and preserve earlier snapshots.

## Reproduce the review from the historical snapshot

Use a separate, disposable PostgreSQL 17 cluster for replay. Scripts check specific starting states. Running every SQL file alphabetically would mix previews, writes and checks.

1. [Replay the author and source review](../scripts/bash/replay_editorial_review_offline.sh) from the historical 2,509-record snapshot through step 18. This Bash script takes the PostgreSQL 17 binary directory and a new scratch directory. It uses Python 3 and single-user PostgreSQL. Run it as a non-root user on Linux with the `C.utf8` locale available.
2. The [deduplication checkpoint script](../scripts/bash/rebuild_dedup_checkpoint.sh) requires a separately verified **2,496-record** archive and stops at step 113. The [Fuhrmann checkpoint script](../scripts/bash/rebuild_fuhrmann_checkpoint.sh) is an alternative starting from that same archive and stops at step 172. Neither accepts the historical 2,509-record snapshot as its starting state. The 2,496-record checkpoint is a distinct intermediate artefact; do not substitute the final 2,310-record dump.
3. For the remaining steps, follow the [execution log](../logs/execution_log.md) in numerical order from the chosen checkpoint. The [review runner](../scripts/bash/review_print_cases.sh) uses the isolated database `zuily_merge_test` on port 55439. Its `verify` mode **applies and commits changes** after a rollback preview. Use it only on a trusted local test machine.
4. Run the [database validation checks](../sql/10_validate_database.sql) and the [duplicate audit](../scripts/bash/audit_tauvel_checkpoint.sh) against the test cluster. Compare the counts with the [final report](../data/review/deduplication-status-2026-12-20.md).

To replay steps 71–213 after [the Dubuc rebuild](../scripts/bash/rebuild_dubuc_test.sh), run `bash scripts/bash/review_print_cases.sh /usr/lib/postgresql/17/bin /path/to/stopped-step-70-cluster apply71-213`. This **commits each step** on the disposable cluster. The [step 173 decision](../sql/data/173_fuhrmann.inc) uses different wording from the [archived run](../logs/rehearsals/173/data/173_fuhrmann.inc) in the note on record 669 and the archive entry for 2699. For the published fingerprints and step 320 export, start from the step 213 dump.

The read-only `sql/diagnostics/inspect_*_merge.sql` reports retain their original paths; run them with `psql -X -v ON_ERROR_STOP=1 -f` so the shared relative `\ir` includes resolve. The `inspect` mode of the Bash review commands uses this entry point.

The [execution-log guide](../logs/README.md) explains the provenance of the historical log and the limits of early entries.

## Browse and edit linked authors

After [migration 006](../sql/migrations/006_authors.sql), `book` is a view that displays credits as `Firstname LASTNAME`, with coauthors separated by semicolons. The migration expects the reviewed snapshot and runs as part of the author replay.

| To change | Edit | How |
| --- | --- | --- |
| Title, volume, publisher, year, edition or ISBN | `book_record` | Select the correct edition by `book_id`. ISBN is optional and may repeat. |
| A person's name | `authors` | Check for homonyms first. A correction affects every linked book. |
| Author order | `book_author` | Link `book_id` and `author_id` with positions starting at 1. |
| Incomplete credits | `book_record` | Keep ambiguous text in `unresolved_authors` until reviewed. Use `additional_authors` for an incomplete list. |
| Copies at a location | `book_availability` | Check the location and source before changing a count. |

Keep missing names null. Never create an author named “et al.” Preserve original import rows and use `book_source` to trace citations.

## Development and roadmap updates

For an independent import experiment, start with an empty database. Run the [top-level SQL scripts](../sql) 01–08 in order, stage CSV files with the [importer](../scripts/python/import_csv.py), then run the [loader](../sql/09_load_books_from_import.sql) and [validation checks](../sql/10_validate_database.sql). This builds the initial schema, not the editorial review.

Edit the [Draw.io source](../data/drawio/mathematics-roadmap.drawio) in [diagrams.net](https://app.diagrams.net/), export the [SVG](../data/svg/mathematics-roadmap.drawio.svg), and update the [topic list](../data/md/mathematics-roadmap-topics.md) alongside it.

- [Database design and import mapping](database_design.md)
- [Backup helper](../scripts/powershell/backup_database.ps1), [schema tests](../scripts/powershell/test_schema.ps1) and [README link checker](../scripts/powershell/check_readme_links.ps1)
- [Contribution and logging instructions](../AGENTS.md)
