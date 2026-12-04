# Commercial use matrix (NSAL 1.0 RC2)

Explains LICENSE; it does not change it. If this table and LICENSE disagree, LICENSE controls and the table has a defect. Results: **Permitted** (no request needed), **Conditions** (permitted with limits), **Agreement** (needs the Licensor's written commercial license, LICENSE Section 3), **Open** (the text does not settle it, see [DRAFTING-DEFECTS](../legal/DRAFTING-DEFECTS.md)).

| # | Activity | Result | Basis and example |
|---|---|---|---|
| 1 | Personal use | Permitted | 1.8, Sec 2. A person runs it at home. |
| 2 | Educational use | Permitted | 1.8. A student studies it for a course. |
| 3 | Academic research | Permitted | 1.8. A researcher modifies it for a paper. Publishing the paper is fine. |
| 4 | Independent experimentation | Permitted | 1.8. A freelancer tries it on a toy project with no client. |
| 5 | Noncommercial development | Permitted | Sec 2(c). Bug fixes, forks. |
| 6 | Noncommercial redistribution | Conditions | Sec 2(d), 5. License text and notices kept, changes marked. |
| 7 | Internal corporate evaluation | Conditions | 1.7. Up to 30 consecutive days, no production use (DD-13). |
| 8 | Internal enterprise deployment | Agreement | 1.6(e). A bank runs it in production. |
| 9 | Commercial internal deployment | Agreement | 1.6(e). A startup uses it to run its own business. |
| 10 | Paid software distribution | Agreement | 1.6(a). |
| 11 | Commercial redistribution | Agreement | 1.6(a), (d). |
| 12 | SaaS operations | Agreement | 1.6(b). A cloud provider offers it as a service. |
| 13 | Paid API services | Agreement | 1.6(b). |
| 14 | Hosted software services | Agreement if paid or for a business; Open if free for others | 1.6(b), DD-2. |
| 15 | Commercial integrations | Agreement | 1.6(c), when the Covered Software is inside a revenue product. Separate software that only talks to it is not a Modification (6.5), but running it commercially is still Commercial Use. |
| 16 | White label distribution | Agreement | 1.6(d). |
| 17 | OEM licensing | Agreement | 1.6(a), (c). |
| 18 | Commercial sublicensing | Agreement | Sec 3, 5. Recipients get a direct license; nobody can sublicense without an agreement. |
| 19 | Enterprise licensing | Agreement | Sec 3. |
| 20 | Resale and bundling | Agreement | 1.6(a), (c), (d). |
| 21 | Commercial consulting involving the software | Open | Teaching a client how it works is not listed in 1.6. Running or installing it in the client's business is Commercial Use (DD-3). |
| 22 | Managed services | Agreement | 1.6(b). |
| 23 | Commercial use of modified versions | Agreement | Sec 2 last paragraph. Modifying does not change the nature of a use. |
| 24 | Commercial use of derivatives | Agreement | Same. |
| 25 | Use by contractors and affiliates | Open | Not addressed (DD-3). Treat as Commercial Use when done for a business. |
| 26 | An employee learning on their own time | Permitted | 1.8 (see legal/SCENARIOS.md 32). |
| 27 | An employee using it in the employer's production | Agreement | 1.6(e). Being employed is not itself commercial exploitation; deployment for the employer is. |

## Examples by person

- **Individual or student:** all of rows 1 to 6 need nothing.
- **Researcher:** rows 3, 5 and 6; a university lab publishing results is Noncommercial. A lab selling a product built on it needs an Agreement.
- **Freelancer:** experiments are fine (row 4); delivering it inside a client's product is not (row 15, 21).
- **Company or startup:** evaluate for up to 30 days (row 7), then ask the Licensor (rows 8, 9).
- **Software publisher:** rows 10, 11, 16, 17, 20 all need an Agreement.
- **Cloud provider:** rows 12, 14, 22 need an Agreement.
- **Enterprise customer of a licensee:** gets only what the licensee's Agreement lets it pass on. The Agreement must say so.

## What a commercial agreement should state

Software and versions; authorized activities, products and services; territory; duration and renewal; fees and payment; distribution, modification and sublicensing rights; support; security responsibilities; termination; IP ownership; confidentiality; liability; dispute resolution. No universal agreement exists. Each copyright holder issues their own. See [COMMERCIAL-LICENSE.md](../COMMERCIAL-LICENSE.md) and [templates/commercial-request.txt](../templates/commercial-request.txt).
