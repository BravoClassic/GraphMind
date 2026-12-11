#!/usr/bin/env bash
# Creates the GitHub Projects (v2) board for GraphMind and fills it with all 64 issues.
# Run on your Mac from the repo root:   bash scripts/setup_project_board.sh
# Needs: gh (logged in as BravoClassic) with the `project` scope, and jq.
#   gh auth refresh -s project,read:project
# Safe to re-run: it reuses an existing board with the same title and skips items already on it.
set -euo pipefail

OWNER="BravoClassic"
REPO="GraphMind"
TITLE="GraphMind — Graph Intelligence and Machine Learning"
FIELDS_JSON="$(dirname "$0")/project_fields.json"

command -v jq >/dev/null || { echo "jq is required (brew install jq)"; exit 1; }

echo "==> Finding or creating project"
PNUM=$(gh project list --owner "$OWNER" --format json --limit 100 | jq -r --arg t "$TITLE" '.projects[] | select(.title==$t) | .number' | head -1)
if [[ -z "${PNUM}" ]]; then
  PNUM=$(gh project create --owner "$OWNER" --title "$TITLE" --format json | jq -r '.number')
fi
PID=$(gh project view "$PNUM" --owner "$OWNER" --format json | jq -r '.id')
gh project link "$PNUM" --owner "$OWNER" --repo "$OWNER/$REPO" >/dev/null 2>&1 || true
echo "    project #$PNUM ($PID)"

field_id () { gh project field-list "$PNUM" --owner "$OWNER" --format json --limit 50 | jq -r --arg n "$1" '.fields[] | select(.name==$n) | .id'; }
ensure_select () {  # name, comma-separated options
  [[ -n "$(field_id "$1")" ]] || gh project field-create "$PNUM" --owner "$OWNER" --name "$1" --data-type SINGLE_SELECT --single-select-options "$2" >/dev/null
}
ensure_field () {   # name, type
  [[ -n "$(field_id "$1")" ]] || gh project field-create "$PNUM" --owner "$OWNER" --name "$1" --data-type "$2" >/dev/null
}

echo "==> Status options: Backlog, Ready, In Progress, In Review, Done"
STATUS_ID=$(field_id "Status")
gh api graphql -f query='
mutation($f:ID!){ updateProjectV2Field(input:{fieldId:$f, singleSelectOptions:[
 {name:"Backlog",color:GRAY,description:""},{name:"Ready",color:BLUE,description:""},
 {name:"In Progress",color:YELLOW,description:""},{name:"In Review",color:PURPLE,description:""},
 {name:"Done",color:GREEN,description:""}]}){ projectV2Field{ ... on ProjectV2SingleSelectField { name } } } }' \
 -f f="$STATUS_ID" >/dev/null \
 || echo "    !! Could not rename Status options via API. In the board: Status field ⋯ → edit options to Backlog/Ready/In Progress/In Review/Done, then re-run."

echo "==> Custom fields"
ensure_select "Priority" "P0,P1,P2"
ensure_select "Component" "Graph algorithms,Knowledge graph,Retrieval,Graph ML,Spectral & graphons,Multimodal,Evaluation,Platform & delivery"
ensure_select "Difficulty" "Beginner,Intermediate,Advanced,Research-level"
ensure_select "Research category" "Foundations,Applied ML / IR,Systems,Research extension"
ensure_field  "Estimated effort" NUMBER
ensure_field  "Learning objective" TEXT
# Milestone is a built-in project field that mirrors each issue's repository milestone — enable it in any view via "+ → Milestone".

FIELDS=$(gh project field-list "$PNUM" --owner "$OWNER" --format json --limit 50)
fid () { jq -r --arg n "$1" '.fields[] | select(.name==$n) | .id' <<<"$FIELDS"; }
oid () { jq -r --arg n "$1" --arg o "$2" '.fields[] | select(.name==$n) | .options[] | select(.name==$o) | .id' <<<"$FIELDS"; }

ITEMS=$(gh project item-list "$PNUM" --owner "$OWNER" --format json --limit 200)
item_for () { jq -r --argjson n "$1" '.items[] | select(.content.number==$n) | .id' <<<"$ITEMS"; }

echo "==> Adding issues and setting fields"
jq -c '.[]' "$FIELDS_JSON" | while read -r row; do
  n=$(jq -r .n <<<"$row")
  ITEM=$(item_for "$n")
  if [[ -z "$ITEM" ]]; then
    ITEM=$(gh project item-add "$PNUM" --owner "$OWNER" --url "https://github.com/$OWNER/$REPO/issues/$n" --format json | jq -r .id)
  fi
  set_sel () { gh project item-edit --id "$ITEM" --project-id "$PID" --field-id "$(fid "$1")" --single-select-option-id "$(oid "$1" "$2")" >/dev/null; }
  set_sel "Status"            "$(jq -r .status     <<<"$row")"
  set_sel "Priority"          "$(jq -r .priority   <<<"$row")"
  set_sel "Component"         "$(jq -r .component  <<<"$row")"
  set_sel "Difficulty"        "$(jq -r .difficulty <<<"$row")"
  set_sel "Research category" "$(jq -r .research   <<<"$row")"
  gh project item-edit --id "$ITEM" --project-id "$PID" --field-id "$(fid "Estimated effort")" --number "$(jq -r .effort <<<"$row")" >/dev/null
  gh project item-edit --id "$ITEM" --project-id "$PID" --field-id "$(fid "Learning objective")" --text "$(jq -r .learning <<<"$row")" >/dev/null
  echo "    #$n"
done

cat <<EOF

Done: https://github.com/users/$OWNER/projects/$PNUM

GitHub's API can't create saved views, so add these seven in the browser (each takes ~20 s: "+ New view", set layout, paste the filter, then rename):
  1. Kanban board          Board layout, group by Status
  2. Learning roadmap      Table, group by Milestone, sort by Title
  3. MVP implementation    Board, filter:  priority:P0
  4. Graph algorithms      Table, filter:  component:"Graph algorithms","Spectral & graphons"
  5. ML experiments        Table, filter:  component:"Graph ML","Retrieval","Evaluation"
  6. Research extensions   Table, filter:  priority:P2
  7. My assigned issues    Table, filter:  assignee:@me -status:Done
EOF
