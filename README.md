# vial-delivery-fixture

A throwaway repository for Vial's live delivery test. Everything here is synthetic.
Pull requests are opened, repaired and merged by automated test sessions.

`sh sum.sh 2 3` prints `5`. Scripts in `ops/` follow the same shape, each with its cases in
`ops/<name>.cases`. `sh test.sh` runs every case; it is the one required check.
