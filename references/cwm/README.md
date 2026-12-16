# Common Warehouse Metamodel (CWM) 1.1

Use this as a reference for **modeling operational metadata**, not as a mandate
to adopt CWM serialization or a database schema. Start with the
[deployment and metadata guide](field-guide.md). The authoritative source is
the [OMG CWM 1.1 publication](https://www.omg.org/spec/CWM/1.1/).

## Get the originals once; read them offline

From Academy's root, on a connected Linux machine with Bash, curl, and
GNU coreutils:

```sh
bash references/cwm/fetch-cwm.sh
bash references/cwm/fetch-cwm.sh --check
```

The first command downloads original bytes from OMG and verifies every file.
The second verifies existing files without using the network. A repeat
download reuses files that already match. Point Codex at
`references/cwm/.downloads/CWM-1.1.pdf` and this guide. The files are ignored
by Git: pulling the branch will not populate them, and each new checkout
needs its own download or local copy as permitted by OMG's terms.

If Codex needs searchable plain text, optionally use Poppler locally:

```sh
pdftotext -layout references/cwm/.downloads/CWM-1.1.pdf references/cwm/.downloads/CWM-1.1.txt
```

Use the original PDF for diagrams, multiplicities and constraints; text
extraction can scramble diagram labels and association ends.

## What was retrieved

| Files in `.downloads/` | Authority and scope |
| --- | --- |
| `CWM-1.1.pdf` | Normative 1.1, Volume 1, March 2003, OMG formal/03-03-02, 576 PDF pages. Start here for CWM 1.1 semantics. |
| `02-05-01.xml` and `02-05-02.dtd` | Official companion metamodel export (MOF 1.3 / XMI 1.1) and DTD. OMG labels these CWM **1.0** even though they are linked from the 1.1 page. |
| 27 `*Module.idl` files | Every IDL file linked by OMG, including Core, SoftwareDeployment, Relational, Transformation, and WarehouseProcess. Historical interfaces for reference, not a standalone build: `Reflective.idl` and `WarehouseOperationModule.idl` are referenced by includes but not listed on the CWM 1.1 page. Use chapter 16 for Warehouse Operation. |
| `CWM.mdl` | Non-normative CWM 1.0 Rational Rose model. The downloaded file is a ZIP archive despite its extension. |

[sources.tsv](sources.tsv) records the URLs; [SHA256SUMS](SHA256SUMS) pins the
verified bytes. For later clarifications, use the
[OMG 1.1 issue tracker](https://issues.omg.org/issues/spec/CWM/1.1?view=ALL)
and distinguish open issues from resolutions.

The sources remain under OMG's terms, printed at the front of the PDF;
Academy's license does not apply to them. The Git repo contains this guide,
the manifest, and the downloader, not a republished copy of the sources.
