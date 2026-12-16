# Pack unique costume sizes

**Film costumes** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#2907) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#pack-unique-costume-sizes)

**How many size labels should we print?** A costume team labels one rack for each size. Printing a label per actor would repeat sizes and waste space.

Put each costume on a hook. Two items can belong on the same rack, even if different people wear them.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-pack-unique-costume-sizes.git
cd example-pack-unique-costume-sizes
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | fit | actor |
| --- | --- | --- |
| Coat | Large | Dara |
| Cape | Small | Aman |
| Hat | Large | Lina |
| Vest | Medium | Gio |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.wardrobe` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, fit, actor
FROM unishop.wardrobe
ORDER BY id;
```

Scan four costume records. Coat and Hat both use Large, so a simple list repeats that label.

### 2. Answer the question

```sql
SELECT DISTINCT fit
FROM unishop.wardrobe
ORDER BY fit;
```

Choose distinct sizes. Large, Medium and Small each appear once. We only need three labels.

```json
[
  {
    "fit": "Large"
  },
  {
    "fit": "Medium"
  },
  {
    "fit": "Small"
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Try adding a second small cape. The costume list grows, and the set of sizes stays the same.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
