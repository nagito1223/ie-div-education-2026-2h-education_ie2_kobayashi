# リポジトリの準備

### **WSLで作業**

- VSCodeでWSLに接続する (開発コンテナーではない)

- ターミナルでgitリポジトリをクローンしたディレクトリに移動する​

- 以下コマンドを実行する
  ```
  git fetch upstream
  git checkout main
  git merge upstream/main
  git push origin main
  ```

### **devcontainerで作業**

- 環境変数を設定（以下は設定例。値は各自変更する。）
  ```
  # 英数字のみ。記号は使わないこと
  export YYYYMMDD=20251119
  export YOURNAME=moriryota
  export AWSACCOUNT=456247443832
  ```

- 以下コマンドで文字列を置換　**※YYYYMMDDなどは置換せずそのまま実行(前手順で設定した環境変数が使用される)**
  ```
  cd リポジトリをクローンしたディレクトリ/education_iex_名前/03-terraform
  find . -type f -exec sed -i "s/YYYYMMDD/${YYYYMMDD}/g" {} +
  find . -type f -exec sed -i "s/YOURNAME/${YOURNAME}/g" {} +
  find . -type f -exec sed -i "s/AWSACCOUNT/${AWSACCOUNT}/g" {} +
  ```

- 変更をGitにコミット
  ```
  git add .
  git commit -m "terraform setup"
  git push
  ```

- 環境変数を設定（以下は設定例。値は各自変更する。）
  ```
  export GITHUB_TOKEN=github_pat_XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
  export GITHUB_REPO=ie-div-education-2026-2h/education_iex_名前
  ```

- Issue作成スクリプトを実行する
  ```
  cd 03-terraform/script
  /usr/bin/python3 create_issues.py terraform
  ```

### **ブラウザで作業**

- `education_iex_名前`リポジトリにブラウザでアクセス。Issueタブを確認し、Issueが作成されていることを確認する。
