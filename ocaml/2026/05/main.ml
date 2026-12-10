let to_digit x = Char.code '0' + x |> Char.chr

let replace a b n =
  let a_to_b c = if c = a then b else c in
  string_of_int n |> String.map a_to_b |> int_of_string

let parse str =
  match Utils.parse_integers str with
  | a :: b :: _ -> replace (to_digit a) (to_digit b)
  | a :: _ ->
      if String.contains str '*' then ( * ) a
      else if String.contains str '/' then fun x -> x / a
      else fun x -> (x * 10) + a
  | _ ->
      if str = "[bksp]" then fun x -> x / 10
      else fun x -> Printf.sprintf "%o" x |> int_of_string

let solve part buttons =
  let seen = Hashtbl.create 10 in
  let q = List.to_seq [ (0, 0) ] |> Queue.of_seq in
  while Queue.length q > 0 do
    let pos, cost = Queue.pop q in
    let neighbours fn =
      let pos' = fn pos in
      if (part <> 2 || pos' <= 9999) && not (Hashtbl.mem seen pos') then (
        Hashtbl.add seen pos' ();
        if part = 2 || cost < 3 then Queue.push (pos', cost + 1) q)
    in
    List.iter neighbours buttons
  done;
  Hashtbl.to_seq_keys seen |> List.of_seq |> Utils.sum

let () =
  let line = Utils.read_lines Sys.argv.(1) |> String.concat " " in
  let buttons = Utils.parse_words line |> List.map parse in
  Printf.printf "Part 1: %d\n" (solve 1 buttons);
  Printf.printf "Part 2: %d\n" (solve 2 buttons)
