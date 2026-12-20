#!/usr/bin/env bats

setup () {
  name="abricate"
  bats_require_minimum_version 1.5.0
  dir=$(dirname "$BATS_TEST_FILENAME")
  cd "$dir"
  exe="$dir/../bin/$name"
  cpus=$(nproc)
}

@test "Script syntax check" {
  run -0 perl -c "$exe"
}
@test "Database downloader syntax check" {
  run -0 perl -c "$dir/../bin/abricate-get_db"
}
@test "Database downloader reads and writes FASTA" {
  local root="$BATS_TEST_TMPDIR/db"
  mkdir -p "$root/ecoli_vf/src"
  printf '>SPG01 alpha description [strain]\r\natg ccc\r\nggg taa\r\n>SPG01 duplicate\natgn\n>SPG02 reverse\nATGTAACCC\n>SPG03 both strands\nTAACCCTTA\n>SPG04 long sequence\n%s\n' \
    "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA" > "$root/ecoli_vf/src/ecoli_vf.ffn"

  run -0 "$dir/../bin/abricate-get_db" --dbdir "$root" --db ecoli_vf --debug
  [[ "$output" =~ "Duplicate ID 'SPG01'" ]]
  [[ "$output" =~ "SPG03 - revcom has internal stop codons too" ]]
  cat > "$BATS_TEST_TMPDIR/expected" <<'EOF'
>ecoli_vf~~~SPG01~~~SPG01~~~ alpha description
ATGCCCGGGTAA
>ecoli_vf~~~SPG01_dupe~~~SPG01_dupe~~~ duplicate
ATGN
>ecoli_vf~~~SPG02~~~SPG02~~~ reverse
GGGTTACAT
>ecoli_vf~~~SPG03~~~SPG03~~~ both strands
TAACCCTTA
>ecoli_vf~~~SPG04~~~SPG04~~~ long sequence
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAA
EOF
  run -0 diff -u "$BATS_TEST_TMPDIR/expected" "$root/ecoli_vf/sequences"
}
@test "Database downloader handles protein FASTA" {
  local root="$BATS_TEST_TMPDIR/db"
  mkdir -p "$root/bacmet2/src" "$BATS_TEST_TMPDIR/bin"
  printf '#!/bin/sh\nexit 0\n' > "$BATS_TEST_TMPDIR/bin/makeblastdb"
  chmod +x "$BATS_TEST_TMPDIR/bin/makeblastdb"
  printf '>BAC0098|ctpC|sp|P0A502 protein description\nmpep-*\n' > "$root/bacmet2/src/bacmet2.fa"

  run -0 env PATH="$BATS_TEST_TMPDIR/bin:$PATH" "$dir/../bin/abricate-get_db" --dbdir "$root" --db bacmet2
  [[ "$output" =~ "1 prot sequences" ]]
  run -0 cat "$root/bacmet2/sequences"
  [[ "$output" == $'>bacmet2~~~ctpC-BAC0098~~~sp:P0A502~~~ protein description\nMPEPXX' ]]
}
@test "Database downloader reads NCBI FASTA records" {
  local root="$BATS_TEST_TMPDIR/db"
  mkdir -p "$root/ncbi/src"
  cat > "$root/ncbi/src/amr_cds.ffn" <<'EOF'
>WP_1|NG_1|1|1|geneA|family|product_name coordinates
atgcccgggtaaatgcccgggtaaatgcccgggtaa
atgcccgggtaaatgcccgggtaaatgcccgggtaa
>WP_2|NG_2|1|2|fusion|family|fusion_product
ATGCCCGGG
>WP_3|NG_3|1|1|other|family|other_product
ATGCCCTAA
EOF
  printf 'a\tb\tc\td\tscope\ttype\tsubtype\tclass\tsubclass\tprotein\trefseq_nucleotide_accession\n1\t2\t3\t4\tcore\tAMR\tAMR\tclass\tBETA LACTAM/DRUG\tWP_1\tNG_1.1\n1\t2\t3\t4\tplus\tAMR\tAMR\tclass\tDRUG\tWP_3\tNG_3.1\n' > "$root/ncbi/src/amr_cds.tsv"

  run -0 "$dir/../bin/abricate-get_db" --dbdir "$root" --db ncbi
  run -0 cat "$root/ncbi/sequences"
  [[ "$output" == $'>ncbi~~~geneA~~~NG_1.1~~~BETA_LACTAM;DRUG product name\natgcccgggtaaatgcccgggtaaatgcccgggtaaatgcccgggtaaatgcccgggtaa\natgcccgggtaa' ]]
}
@test "Database downloader rejects malformed FASTA" {
  local root="$BATS_TEST_TMPDIR/db"
  mkdir -p "$root/ecoli_vf/src"
  printf 'sequence without header\n' > "$root/ecoli_vf/src/ecoli_vf.ffn"
  run ! "$dir/../bin/abricate-get_db" --dbdir "$root" --db ecoli_vf
  [[ "$output" =~ "Invalid FASTA file" ]]
  printf '>  \nATGC\n' > "$root/ecoli_vf/src/ecoli_vf.ffn"
  run ! "$dir/../bin/abricate-get_db" --dbdir "$root" --db ecoli_vf
  [[ "$output" =~ "Empty ID" ]]
}
@test "Version" {
  run -0 $exe --version
  [[ "$output" =~ "$name " ]]
}
@test "Help" {
  run -0 $exe --help
  [[ "$output" =~ "identity" ]]
}
@test "Check deps" {
  run -0 $exe --check
  [[ "$output" =~ "OK." ]]
}
@test "No parameters" {
  run ! $exe
}
@test "Bad option" {
  run ! $exe --semmelweiss
  [[ "$output" =~ "Unknown" ]]
}
@test "Set up  databases" {
  run $exe --setupdb
}
@test "List databases" {
  run -0 $exe --list
  [[ "$output" =~ "ncbi" ]]
  [[ "$output" =~ "card" ]]
}

@test "FASTA input" {
  run -0 $exe -q assembly.fa
  [[ "${lines[0]}" =~ "SEQUENCE" ]]
  [[ "$output" =~ "blaZ" ]]
  [[ "$output" =~ "FOSFOMYCIN" ]]
}
@test "GENBANK input" {
  run -0 $exe -q assembly.gbk
  [[ "${lines[0]}" =~ "SEQUENCE" ]]
  [[ "$output" =~ "blaZ" ]]
  [[ "$output" =~ "FOSFOMYCIN" ]]
}
@test "GZIP compressed" {
  run -0 $exe -q assembly.fa.gz
  [[ "${lines[0]}" =~ "SEQUENCE" ]]
  [[ "$output" =~ "blaZ" ]]
  [[ "$output" =~ "FOSFOMYCIN" ]]
}
@test "BZIP2 compressed" {
  run -0 $exe -q assembly.fa.gz
  [[ "${lines[0]}" =~ "SEQUENCE" ]]
  [[ "$output" =~ "blaZ" ]]
  [[ "$output" =~ "FOSFOMYCIN" ]]
}
@test "Option --quiet" {
  run -0 $exe --quiet assembly.fa
  [[ ! "$output" =~ "Processing:" ]]
}
@test "Option --csv" {
  run -0 $exe -q --csv assembly.fa
  [[ "${lines[0]}" =~ "SEQUENCE,START,END" ]]
}
@test "Option --identity" {
  run -0 $exe -q --identity assembly.fa
  [[ "${lines[0]}" =~ "%IDENTITY" ]]
}
@test "Option --noheader" {
  run -0 $exe -q --noheader assembly.fa
  [[ ! "${lines[0]}" =~ "SEQUENCE" ]]
}
@test "Option --threads" {
  run -0 $exe -q --threads $cpus assembly.gbk.gz
  [[ "$output" =~ "START" ]]
}

@test "Bad --minid" {
  run ! $exe --minid BADNUMBER assembly.fa
}
@test "Bad --mincov" {
  run ! $exe --mincov BADNUMBER assembly.fa
}
@test "Bad --threads" {
  run ! $exe --threads -666 assembly.fa
}
