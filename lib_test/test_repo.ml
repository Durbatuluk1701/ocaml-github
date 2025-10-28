open OUnit
open Github_t

let test_list_languages () =
  let languages = Github_j.languages_of_string {|{
    "C": 78769,
    "Python": 7769
  }|}
  in
  "C should be 78769" @?
    ((List.assoc "C" languages) = 78769);
  "Python should be 7769" @?
    ((List.assoc "Python" languages) = 7769)

let test_get_branch () =
  let branch = Github_j.repo_branch_of_string {|{
    "name": "master",
    "commit": {
      "sha": "6dcb09b5b57875f334f61aebed695e2e4193db5e",
      "url": "https://api.github.com/repos/octocat/Hello-World/commits/c444133a016204360677579b4a896b52824b267c"
    }
  }|}
  in
  "name should be master" @?
    (branch.repo_branch_name = "master")

let suite = "Repo" >::: [
  "test_list_languages" >:: test_list_languages;
  "test_get_branch" >:: test_get_branch;
]

let _ =
  run_test_tt_main suite
