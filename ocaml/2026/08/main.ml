let parse lines =
  let input =
    List.map (fun x -> Utils.parse_words x |> List.rev |> List.hd) lines
  in
  match input with
  | a :: b :: c :: _ -> (a, int_of_string b - 1, int_of_string c)
  | _ -> failwith "bad input"

let solve (seed, pass_pos, pass_len) =
  let req_len = pass_pos + pass_len in
  let arr = Array.make req_len ' ' in
  let copy src dst len =
    let piece =
      Array.sub arr src len |> Array.to_list |> List.rev |> Array.of_list
    in
    let len' = min len (req_len - dst) in
    Array.blit piece 0 arr dst len'
  in
  let rec aux src dst =
    Array.to_seq arr |> String.of_seq |> prerr_endline;
    copy src dst (src + 1);
    if req_len >= dst + src + 1 then aux (src + 1) (dst + (src + 1))
  in
  let seed_len = String.length seed in
  let seed' = String.to_seq seed |> Array.of_seq in
  Array.blit seed' 0 arr 0 seed_len;
  aux 0 seed_len;
  Array.sub arr pass_pos pass_len |> Array.to_seq |> String.of_seq

let () =
  let puzzle = Utils.read_lines Sys.argv.(1) |> parse in
  solve puzzle |> print_endline
