![GitHub Release](https://img.shields.io/github/v/release/tseemann/abricate)
![Conda Downloads](https://img.shields.io/conda/dn/bioconda/abricate)
![CI Status](https://github.com/tseemann/abricate/actions/workflows/CI.yml/badge.svg)
[![License: GPL v2](https://img.shields.io/badge/License-GPL%20v2-blue.svg)](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html)
[![European Galaxy server](https://img.shields.io/badge/usegalaxy-.eu-brightgreen?logo=data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABgAAAASCAYAAABB7B6eAAAABGdBTUEAALGPC/xhBQAAACBjSFJNAAB6JgAAgIQAAPoAAACA6AAAdTAAAOpgAAA6mAAAF3CculE8AAAACXBIWXMAAAsTAAALEwEAmpwYAAACC2lUWHRYTUw6Y29tLmFkb2JlLnhtcAAAAAAAPHg6eG1wbWV0YSB4bWxuczp4PSJhZG9iZTpuczptZXRhLyIgeDp4bXB0az0iWE1QIENvcmUgNS40LjAiPgogICA8cmRmOlJERiB4bWxuczpyZGY9Imh0dHA6Ly93d3cudzMub3JnLzE5OTkvMDIvMjItcmRmLXN5bnRheC1ucyMiPgogICAgICA8cmRmOkRlc2NyaXB0aW9uIHJkZjphYm91dD0iIgogICAgICAgICAgICB4bWxuczp0aWZmPSJodHRwOi8vbnMuYWRvYmUuY29tL3RpZmYvMS4wLyI+CiAgICAgICAgIDx0aWZmOlJlc29sdXRpb25Vbml0PjI8L3RpZmY6UmVzb2x1dGlvblVuaXQ+CiAgICAgICAgIDx0aWZmOkNvbXByZXNzaW9uPjE8L3RpZmY6Q29tcHJlc3Npb24+CiAgICAgICAgIDx0aWZmOk9yaWVudGF0aW9uPjE8L3RpZmY6T3JpZW50YXRpb24+CiAgICAgICAgIDx0aWZmOlBob3RvbWV0cmljSW50ZXJwcmV0YXRpb24+MjwvdGlmZjpQaG90b21ldHJpY0ludGVycHJldGF0aW9uPgogICAgICA8L3JkZjpEZXNjcmlwdGlvbj4KICAgPC9yZGY6UkRGPgo8L3g6eG1wbWV0YT4KD0UqkwAAAn9JREFUOBGlVEuLE0EQruqZiftwDz4QYT1IYM8eFkHFw/4HYX+GB3/B4l/YP+CP8OBNTwpCwFMQXAQPKtnsg5nJZpKdni6/6kzHvAYDFtRUT71f3UwAEbkLch9ogQxcBwRKMfAnM1/CBwgrbxkgPAYqlBOy1jfovlaPsEiWPROZmqmZKKzOYCJb/AbdYLso9/9B6GppBRqCrjSYYaquZq20EUKAzVpjo1FzWRDVrNay6C/HDxT92wXrAVCH3ASqq5VqEtv1WZ13Mdwf8LFyyKECNbgHHAObWhScf4Wnj9CbQpPzWYU3UFoX3qkhlG8AY2BTQt5/EA7qaEPQsgGLWied0A8VKrHAsCC1eJ6EFoUd1v6GoPOaRAtDPViUr/wPzkIFV9AaAZGtYB568VyJfijV+ZBzlVZJ3W7XHB2RESGe4opXIGzRTdjcAupOK09RA6kzr1NTrTj7V1ugM4VgPGWEw+e39CxO6JUw5XhhKihmaDacU2GiR0Ohcc4cZ+Kq3AjlEnEeRSazLs6/9b/kh4eTC+hngE3QQD7Yyclxsrf3cpxsPXn+cFdenF9aqlBXMXaDiEyfyfawBz2RqC/O9WF1ysacOpytlUSoqNrtfbS642+4D4CS9V3xb4u8P/ACI4O810efRu6KsC0QnjHJGaq4IOGUjWTo/YDZDB3xSIxcGyNlWcTucb4T3in/3IaueNrZyX0lGOrWndstOr+w21UlVFokILjJLFhPukbVY8OmwNQ3nZgNJNmKDccusSb4UIe+gtkI+9/bSLJDjqn763f5CQ5TLApmICkqwR0QnUPKZFIUnoozWcQuRbC0Km02knj0tPYx63furGs3x/iPnz83zJDVNtdP3QAAAABJRU5ErkJggg==)](https://usegalaxy.eu/root?tool_id=abricate)
![Don't judge me](https://img.shields.io/badge/Language-Perl_5-steelblue.svg)

# ABRicate
<img src="abricate-logo.jpg" alt="Abricate logo" width="256" align="right" />

Mass screening of contigs for any target sequences, most commonly used for antimicrobial resistance or virulence genes.
It comes bundled with multiple databases: 
NCBI, CARD, ARG-ANNOT, Resfinder, MEGARES, EcOH, PlasmidFinder, Ecoli_VF,
VFDB, VICTORS, BacMet, UPEC/ExPEC VF, VirulenceFinder, CryptoGenotyper.

## Quick Start

```
% abricate 6159.fasta
Using database resfinder:  2130 sequences -  Mar 17, 2017
Processing: 6159.fna
Found 3 genes in 6159.fna
#FILE     SEQUENCE     START   END     STRAND GENE     COVERAGE     COVERAGE_MAP     GAPS  %COVERAGE  %IDENTITY  DATABASE  ACCESSION  PRODUCT        RESISTANCE
6159.fna  NC_017338.1  39177   41186   +      mecA_15  1-2010/2010  ===============  0/0   100.00     100.000    ncbi      AB505628   n/a	     FUSIDIC_ACID
6159.fna  NC_017338.1  727191  728356  -      norA_1   1-1166/1167  ===============  0/0   99.91      92.367     ncbi      M97169     n/a            FOSFOMYCIN
6159.fna  NC_017339.1  10150   10995   +      blaZ_32  1-846/846    ===============  0/0   100.00     100.000    ncbi      AP004832   betalactamase  BETA-LACTAM;PENICILLIN
```

## Installation

Please install using
[Conda](https://bioconda.github.io/):
```
conda install -c conda-forge -c bioconda abricate
abricate --check
abricate --list
```
## Input

Abricate takes any sequence file that `any2fasta` can convert to FASTA files (eg. Genbank,
EMBL), and they can be optionally `gzip` or `bzip2` compressed.
```
abricate assembly.fa 
abricate assembly.fa.gz
abricate assembly.gbk 
abricate assembly.gbk.bz2
```

It can take multiple files at once too:
```
abricate assembly.*
abricate /mnt/ncbi/bacteria/*.gbk.gz 
```

Or you can provide it a "file of file names" (a "FOFN"):
```
% cat test/fofn.txt

assembly.fa
assembly.fa.gz
assembly.gbk
assembly.gbk.bz2

% abricate --fofn test/fofn.txt
```

### FASTQ read input (via KMA)

ABRicate also accepts raw FASTQ reads (`.fastq`, `.fq`, `.fastq.gz`, `.fq.gz`) for **nucleotide databases** using [KMA](https://bitbucket.org/genomicepidemiology/kma) (run `abricate --setupdb` once to build KMA indices):
```
# Paired-end Illumina: pass just R1 (R2 is auto-detected) or both R1 and R2 (automatically consolidated)
abricate sample_R1.fastq.gz
abricate sample_R1.fastq.gz sample_R2.fastq.gz

# Disable R1/R2 auto-pairing and consolidation
abricate --no-pairing sample_R1.fastq.gz

# Oxford Nanopore (long reads >500 bp are auto-detected and mapped with KMA's -ont preset)
abricate ont_reads.fastq.gz
```
Note: KMA only supports nucleotide databases; protein databases (`bacmet2`, `victors`, `clever`, `bagel4`, `isescan`) and `--translated` still require assembled contigs.

## Output

Abricate produces a tab-separated output file with the following columns:

Column | Example | Description
-------|---------|------------
FILE | `Ecoli.fna` | The filename this hit came from
SEQUENCE | `contig000324` | The sequence in the filename
START | `23423` | Start coordinate in the sequence
END | `24117` | End coordinate
STRAND | `+` | Strand + or -
GENE | `tet(M)` | AMR gene name
COVERAGE | `1-1920/1920` | What proportion of the gene is in our sequence
COVERAGE_MAP | `===============` | A visual representation of the hit. `=`=aligned, `.`=unaligned, `/`=has_gaps, `*`=internal_stop_codon (protein DBs)
GAPS | `1/4` | Openings / gaps in subject and query - possible pseudogene?
%COVERAGE | `100.00%` | Proportion of gene covered
%IDENTITY | `99.95%` | Proportion of exact nucleotide matches in the covered part
DATABASE | `ncbi` | The database this sequence comes from
ACCESSION | `NC_009632:49744-50476` | The genomic source of the sequence
PRODUCT | `aminoglycoside O-phosphotransferase APH(3')-IIIa` | Gene product (if available)
RESISTANCE | `TETRACYCLINE;FUSIDIC_ACID` | putative antibiotic resistance phenotype, `;`-separated

If you pass `--scores`, two additional columns (`EVALUE` and `BITSCORE`) from BLAST are appended to the output.

## Databases

ABRicate comes with some pre-downloaded databases:

`--db` | Database | Type | Description
-------|----------|------|------------
`ncbi` | [NCBI AMRFinderPlus](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA313047) | `nucl` | Acquired antimicrobial resistance genes (default)
`card` | [CARD](https://card.mcmaster.ca/) | `nucl` | Comprehensive Antibiotic Resistance Database
`resfinder` | [Resfinder](https://cge.cbs.dtu.dk/services/ResFinder/) | `nucl` | Acquired antimicrobial resistance genes (CGE)
`argannot` | [ARG-ANNOT](http://en.mediterranee-infection.com/article.php?laref=283%26titre=arg-annot) | `nucl` | Antibiotic resistance gene annotation
`megares` | [MEGARES](https://megares.meglab.org/) | `nucl` | Antimicrobial, metal, and biocide resistance genes
`ecoh` | [EcOH](https://github.com/katholt/srst2/tree/master/data) | `nucl` | *E. coli* O and H serotype antigen genes
`plasmidfinder` | [PlasmidFinder](https://cge.cbs.dtu.dk/services/PlasmidFinder/) | `nucl` | Plasmid replicon typing sequences (CGE)
`vfdb` | [VFDB](http://www.mgc.ac.cn/VFs/) | `nucl` | Bacterial virulence factors (set B)
`ecoli_vf` | [Ecoli_VF](https://github.com/phac-nml/ecoli_vf) | `nucl` | *E. coli* virulence factors
`victors` | [VICTORS](https://phidias.us/victors/) | `prot` | Curated microbial virulence factor proteins
`bacmet2` | [BacMet](http://bacmet.biomedicine.gu.se) | `prot` | Antibacterial biocide and metal resistance proteins
`upec_expec_vf` | [UPEC/ExPEC VF DB](https://github.com/FordeGenomics/ST167_Code/blob/main/UPEC-ExPEC_VF/UPEC_ExPEC_VF.tsv) | `nucl` | Uropathogenic and extraintestinal *E. coli* virulence factors
`virulencefinder` | [VirulenceFinder](https://bitbucket.org/genomicepidemiology/virulencefinder_db) | `nucl` | Bacterial virulence genes (CGE)
`cryptogenotyper` | [CryptoGenotyper](https://github.com/phac-nml/CryptoGenotyper) | `nucl` | *Cryptosporidium* 18S rRNA and *gp60* genotyping sequences
`serotypefinder` | [SerotypeFinder](https://bitbucket.org/genomicepidemiology/serotypefinder_db) | `nucl` | *E. coli* O and H antigen serotyping genes (CGE)
`disinfinder` | [DisinFinder](https://bitbucket.org/genomicepidemiology/disinfinder_db) | `nucl` | Disinfectant and biocide resistance genes (CGE)
`fimtyper` | [FimTyper](https://bitbucket.org/genomicepidemiology/fimtyper_db) | `nucl` | *E. coli* *fimH* subtyping alleles (CGE)
`ncbi_stress` | [NCBI AMRFinderPlus Stress](https://www.ncbi.nlm.nih.gov/pathogens/antimicrobial-resistance/AMRFinder/) | `nucl` | Biocide, metal, heat, and acid stress response genes (NCBI)
`ncbi_virulence` | [NCBI AMRFinderPlus Virulence](https://www.ncbi.nlm.nih.gov/pathogens/antimicrobial-resistance/AMRFinder/) | `nucl` | Curated bacterial virulence genes (NCBI)
`resfinderfg` | [ResFinderFG v2.0](https://github.com/RemiGSC/ResFinder_FG_Construction) | `nucl` | Functional metagenomics-derived AMR genes
`mgedb` | [MobileElementFinder](https://bitbucket.org/mhkj/mgedb) | `nucl` | Mobile genetic elements (IS elements, transposons, ICEs, MITEs)
`tadb` | [TADB 2.0](https://bioinfo-mml.sjtu.edu.cn/TADB2/) | `nucl` | Experimentally validated bacterial Type II toxin-antitoxin genes
`clever` | [CLEVER v2.0](https://microbiology.se/clever/) | `prot` | Verified and latent environmental antibiotic resistance gene families
`bagel4` | [BAGEL4](http://bagel4.molgenrug.nl/) | `prot` | Bacterial Class I, II, and III bacteriocin and RiPP core peptides
`isescan` | [ISEScan](https://github.com/xiezhq/ISEScan) | `prot` | Insertion sequence (IS) family transposase reference proteins

Each database folder includes a `metadata.json` file with its homepage, citation, license, version, and download date (printed on stderr when running ABRicate).

You can check what you have installed with the `--list` command.
This lists the available databases in TSV (or CSV with `--csv`) and four
columns:
```
% abricate --list

DATABASE	VERSION	SEQUENCES	DBTYPE
argannot	V6 (July 2019)	2224	nucl
bacmet2	2.0	746	prot
card	4.0.2	6059	nucl
ecoh	70a6c54 (2019-02-26)	597	nucl
ecoli_vf	d3b3b2f (2017-08-11)	2701	nucl
megares	3.00	6635	nucl
ncbi	2026-11-02	8453	nucl
plasmidfinder	2.2.0 (07648fd)	488	nucl
resfinder	2.7.0 (eb6c21a)	3206	nucl
vfdb	setB	35172	nucl
victors	2026-12-29	4063	prot
```

The default database is `ncbi`.
You can choose a different database using the `--db` option:
```
% abricate --db vfdb --quiet 6159.fa

6159.fna  NC_017338.1  2724620  2726149  aur      1-1530/1530     ===============  0/0    100.00     99.346     vfdb      NP_647375	zinc metalloproteinase aureolysin
6159.fna  NC_017338.1  2766595  2767155  icaR     1-561/561       ===============  0/0    100.00     98.930     vfdb      NP_647402	N-acetylglucosaminyltransferase
6159.fna  NC_017338.1  2767319  2768557  icaA     1-1239/1239     ===============  0/0    100.00     99.677     vfdb      NP_647403	n/a
6159.fna  NC_017338.1  2768521  2768826  icaD     1-306/306       ===============  0/0    100.00     99.020     vfdb      NP_647404	n/a
6159.fna  NC_017338.1  2768823  2769695  icaB     1-873/873       ===============  0/0    100.00     99.542     vfdb      NP_647405	n/a
6159.fna  NC_017338.1  2769682  2770734  icaC     1-1053/1053     ===============  0/0    100.00     98.955     vfdb      NP_647406	n/a
6159.fna  NC_017338.1  2771040  2773085  lip      1-2046/2046     ===============  0/0    100.00     98.778     vfdb      NP_647407	triacylglycerol lipase precursor
```

## Combining reports across samples

ABRicate can combine results into a simple matrix of gene presence/absence.
An absent gene is denoted `.` and a present gene is represented by its `%COVERAGE`.
This can be individual abricate reports, or a combined one.

```
# Run abricate on each .fa file
% abricate 1.fna > 1.tab
% abricate 2.fna > 2.tab

# Combine
% abricate --summary 1.tab 2.tab

#FILE     NUM_FOUND  aac(6')-aph(2'')_1  aadD_1  blaZ_32  blaZ_36  erm(A)_1  mecA_15  norA_1  spc_1  tet(M)_7
1.tab     8          100.00              100.00  .        100.00   100.00    100.00   99.91   100.00  100.00
2.tab     3          .                   .       100.00   .        .         100.00   99.91   .       .
```
Or if you ran everything in a single report, it will work too.
```
% abricate *.fna > results.tab
% abricate --summary results.tab > summary.tab
```
To include samples with 0 hits in a single-report summary, pass the sample list with `--fofn`:
```
% abricate --fofn samples.txt > results.tab
% abricate --summary --fofn samples.txt results.tab > summary.tab
```
If you want to use `%IDENTITY` instead of 
`%COVERAGE` you can invoke the `--identity` flag, or use `--count` to output hit counts (`0`, `1`, `2`, …) per gene.
You can also tighten thresholds during `--summary` by passing `--minid` and/or `--mincov` (note: this can only filter out hits already in the report, not recover hits excluded during screening).

## Options

Run `abricate --help` to see all available command line options:
```
SYNOPSIS
  Mass screening of contigs for antimicrobial resistance or virulence genes
AUTHOR
  Torsten Seemann (@torstenseemann)
USAGE
  % abricate --list
  % abricate [options] <contigs.{fasta,gbk,embl}[.gz] ...> > out.tab
  % abricate [options] --fofn fileOfFilenames.txt > out.tab
  % abricate --summary <out1.tab> <out2.tab> <out3.tab> ... > summary.tab
GENERAL
  --help          This help.
  --debug         Verbose debug output.
  --quiet         Quiet mode, no stderr output.
  --version       Print version and exit.
  --check         Check dependencies are installed.
  --threads [N]   Use this many BLAST+/KMA threads [1].
  --fofn [X]      Run on files listed in this file [].
DATABASES
  --setupdb       Format all the BLAST and KMA databases.
  --list          List included databases.
  --datadir [X]   Databases folder [/path/to/abricate/db].
  --db [X]        Database to use [ncbi].
  --db-fasta [X]  Custom FASTA file to use as temporary BLAST database [].
OUTPUT
  --outfmt [X]    Output format: tsv csv bed gff gffseq json fasta [tsv].
  --noheader      Suppress column header row.
  --csv           Output CSV instead of TSV.
  --nopath        Strip filename paths from FILE column.
  --scores        Append EVALUE and BITSCORE columns to output.
FILTERING
  --minid [n.n]   Minimum %identity [80].
  --mincov [n.n]  Minimum %coverage [80].
MODE
  --summary       Summarize multiple reports into a table.
  --identity      Use %IDENTITY instead of %COVERAGE in summary table.
  --count         Use hit count (0, 1, 2, ...) instead of %COVERAGE in summary table.
  --translated    Translate query and search protein version of DB (blastx).
  --no-pairing    Do not auto-pair or consolidate R1/R2 FASTQ files for KMA.
DOCUMENTATION
  https://github.com/tseemann/abricate
```

## Updating the databases

```
# force download of latest version
% abricate-get_db --db ncbi --force

# re-use existing download and just regenerate the database
% abricate-get_db --db ncbi
```

### Manually updating VFDB

Because `www.mgc.ac.cn` currently blocks automated downloads with a WAF/browser check, `abricate-get_db --db vfdb --force` may fail. To update VFDB manually:

1. Download `VFDB_setB_nt.fas.gz` (the full nucleotide dataset) in a web browser from [VFDB Downloads](https://www.mgc.ac.cn/VFs/download.htm).
2. Rename/move it to `vfdb/src/vfdb.fa.gz` inside your ABRicate `--datadir` (default `/path/to/abricate/db`):
```
% mkdir -p /path/to/abricate/db/vfdb/src
% cp VFDB_setB_nt.fas.gz /path/to/abricate/db/vfdb/src/vfdb.fa.gz
```
3. Run `abricate-get_db` **without** `--force` so it reuses the downloaded file and rebuilds the database:
```
% abricate-get_db --db vfdb
```

## Making your own database

For quick, ad-hoc screening against any nucleotide or protein FASTA file without installing it into `--datadir`, pass `--db-fasta` (ABRicate auto-detects `nucl` vs `prot` and indexes it in a temporary directory):
```
% abricate --db-fasta my_genes.fa screen_this.fasta
```

To install a permanent custom database (say `tinyamr`), all you need is a FASTA file of sequences, `tinyamr.fa`.
Ideally the sequence IDs would have the format `>DB~~~ID~~~ACC~~~RESISTANCES DESC`
where `DB` is `tinyamr`, `ID` is the gene name, `ACC` is an accession
number of the sequence source, `RESISTANCES` is the phenotype(s) to report,
and `DESC` can be any textual description.

```
% cd /path/to/abricate/db     # this is the --datadir default option
% mkdir tinyamr
% cp /path/to/tinyamr.fa sequences
% head -n 1 sequences
>tinyamr~~~GENE_ID~~~GENE_ACC~~~RESISTANCES some description here
% abricate --setupdb
% # or just do this: makeblastdb -in sequences -title tinyamr -dbtype nucl -hash_index

% abricate --list
DATABASE  VERSION      SEQUENCES  DBTYPE
tinyamr   2019-Aug-28  173        nucl

% abricate --db tinyamr screen_this.fasta
```

## Testing

ABRicate includes a [BATS](https://github.com/bats-core/bats-core) test suite in `test/test.sh`.
With `bats-core` and ABRicate's dependencies installed (e.g. via `conda env create -f environment.yml`), run:
```
% bats test/test.sh
# or
% make -C test
```

## Etymology

The name "ABRicate" was chosen as the first 3 letters are a common acronym
for "Anti-Biotic Resistance". It also has the form of an English _verb_, 
which suggests the tool actually taking "action" against the problem of antibiotic resistance.
It is also relatively unique in [Google](https://www.google.com.au/search?q=abricate),
and is unlikely to receive an infamous [JABBA Award](http://www.acgt.me/blog/2014/12/1/time-for-a-new-jabba-award-for-just-another-bogus-bioinformatics-acronym).

## Citation

If you publish the results of Abricate please cite both the software _and_
the appropriate database you used with `--db`

* Seemann T, *Abricate*, **Github** `https://github.com/tseemann/abricate`
* NCBI AMRFinderPlus - [doi:10.1038/s41598-021-91456-0](https://pubmed.ncbi.nlm.nih.gov/34135355/)
* CARD - [doi:10.1093/nar/gkac920](https://pubmed.ncbi.nlm.nih.gov/36263822/)
* Resfinder - [doi:10.1093/jac/dkaa345](https://pubmed.ncbi.nlm.nih.gov/32780112/)
* ARG-ANNOT - [doi:10.1128/AAC.01310-13](https://www.ncbi.nlm.nih.gov/pubmed/24145532)
* VFDB - [doi:10.1093/nar/gkv1239](https://www.ncbi.nlm.nih.gov/pubmed/26578559)
* PlasmidFinder - [doi:10.1128/AAC.02412-14](https://www.ncbi.nlm.nih.gov/pubmed/24777092)
* EcOH - [doi:10.1099/mgen.0.000064](https://www.ncbi.nlm.nih.gov/pmc/articles/PMC5343136/)
* MEGARES 3.00 - [doi:10.1093/nar/gkac1047](https://pubmed.ncbi.nlm.nih.gov/36382407/)
* UPEC/ExPEC VF DB - [Forde Lab GitHub](https://github.com/FordeGenomics/ST167_Code/blob/main/UPEC-ExPEC_VF/UPEC_ExPEC_VF.tsv)
* VirulenceFinder - [doi:10.1128/JCM.01269-20](https://pubmed.ncbi.nlm.nih.gov/32669379/)
* CryptoGenotyper - [doi:10.1016/j.fawpar.2021.e00115](https://doi.org/10.1016/j.fawpar.2021.e00115)
* VICTORS - [doi:10.1093/nar/gky999](https://pubmed.ncbi.nlm.nih.gov/30365026/)

## Issues

Please report problems to the [Issues Page](https://github.com/tseemann/abricate/issues).

## License

[GPLv2](https://raw.githubusercontent.com/tseemann/abricate/master/LICENSE)

## Author

[Torsten Seemann](https://tseemann.github.io/)
