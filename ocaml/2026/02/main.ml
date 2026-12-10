let mapping =
  String.to_seq " oygbvr" |> Seq.mapi (fun i v -> (v, i)) |> Hashtbl.of_seq

let rec get_steps pos acc = function
  | [] -> acc
  | pos' :: rest ->
      let bump = if pos' > pos then 0 else 6 in
      get_steps pos' (acc + pos' - pos + bump) rest

let solve puzzle =
  let char_to_int = Hashtbl.find mapping in
  let instructions = String.to_seq puzzle |> List.of_seq |> List.map char_to_int in
  Printf.printf "Part 1: %d\n" (get_steps 6 0 instructions);
  Printf.printf "Part 2: %d\n"
    (get_steps 6 0 (List.sort (Fun.flip compare) instructions))

let () = Utils.read_lines Sys.argv.(1) |> List.iter solve
