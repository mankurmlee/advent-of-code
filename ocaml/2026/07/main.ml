let to_vec str =
  match Utils.parse_integers ~signed:true str with
  | x :: y :: _ -> (x, y)
  | _ -> failwith "bad input"

let at tbl acc words =
  to_vec words.(3) |> Hashtbl.add tbl words.(0);
  acc

let relative tbl acc words =
  let a = words.(0) in
  let d = to_vec words.(2) in
  let b = words.(4) in
  if Hashtbl.mem tbl b then (
    Hashtbl.find tbl b |> Utils.vec_add d |> Hashtbl.add tbl a;
    acc)
  else if Hashtbl.mem tbl a then (
    Utils.vec_sub (Hashtbl.find tbl a) d |> Hashtbl.add tbl b;
    acc)
  else words :: acc

let v_between (x1, y1) (x2, y2) = ((x1 + x2) lsr 1, (y1 + y2) lsr 1)
let v_next (x1, y1) (x2, y2) = (x2 + x2 - x1, y2 + y2 - y1)

let between tbl acc words =
  let a = Hashtbl.find_opt tbl words.(3) in
  let b = Hashtbl.find_opt tbl words.(5) in
  let c = Hashtbl.find_opt tbl words.(0) in
  match (a, b, c) with
  | Some v1, Some v2, None ->
      Hashtbl.add tbl words.(0) (v_between v1 v2);
      acc
  | Some v1, None, Some v3 ->
      Hashtbl.add tbl words.(5) (v_next v1 v3);
      acc
  | None, Some v2, Some v3 ->
      Hashtbl.add tbl words.(3) (v_next v2 v3);
      acc
  | _ -> words :: acc

let process tbl acc words =
  match Array.length words with
  | 4 -> at tbl acc words
  | 5 -> relative tbl acc words
  | 6 -> between tbl acc words
  | _ -> failwith "TODO"

let debug puzzle =
  let f x = Array.to_list x |> String.concat " " |> print_endline in
  List.iter f puzzle

let part1 puzzle =
  let solved = Hashtbl.create 10 in
  let rec eval todo =
    let todo' = List.fold_left (process solved) [] todo in
    if List.length todo = List.length todo' then todo else eval todo'
  in
  (solved, eval puzzle)

let () =
  let solved, unsolved =
    Utils.read_lines Sys.argv.(1)
    |> List.map (fun x -> Utils.parse_words x |> Array.of_list)
    |> part1
  in
  Hashtbl.find solved "SHOVEL" |> Utils.show_vec |> Printf.printf "Part 1: %s\n";
  debug unsolved
