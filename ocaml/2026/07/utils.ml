let fold_left1 f list = List.fold_left f (List.hd list) (List.tl list)

let hashtbl_append tbl key value =
  match Hashtbl.find_opt tbl key with
  | None -> Hashtbl.add tbl key [ value ]
  | Some old -> Hashtbl.replace tbl key (value :: old)

let hashtbl_incr tbl key value =
  match Hashtbl.find_opt tbl key with
  | None -> Hashtbl.add tbl key value
  | Some old -> Hashtbl.replace tbl key (old + value)

let parse_integers ?(signed = false) str =
  let patt = if not signed then "[0-9]+" else "-?[0-9]+" in
  let re = Re.Perl.compile_pat patt in
  Re.all re str |> List.map (fun group -> int_of_string (Re.Group.get group 0))

let parse_words str =
  let re = Re.Perl.compile_pat "\\S+" in
  Re.all re str |> List.map (fun group -> Re.Group.get group 0)

let product = List.fold_left ( * ) 1

let read_lines filename =
  In_channel.with_open_text filename In_channel.input_lines

let replicate n x = List.init n (fun _ -> x)
let show_list f l = List.map f l |> String.concat "; " |> Printf.sprintf "[%s]"
let show_ints = show_list string_of_int

let show_array f arr =
  Array.to_list arr |> List.map f |> String.concat "; "
  |> Printf.sprintf "[|%s|]"

let show_string = Printf.sprintf "\"%s\""
let show_strings = show_list show_string
let show_vec (x, y) = Printf.sprintf "(%d, %d)" x y

let split_at n lst =
  let rec aux n acc lst =
    match (n, lst) with
    | 0, _ -> (List.rev acc, lst)
    | _, [] -> (List.rev acc, [])
    | _, x :: xs -> aux (n - 1) (x :: acc) xs
  in
  aux n [] lst

let sum = List.fold_left ( + ) 0

let to_paragraphs lines =
  let rec aux poem verse = function
    | [] -> List.rev (if verse <> [] then List.rev verse :: poem else poem)
    | line :: rest ->
        if String.trim line = "" then aux (List.rev verse :: poem) [] rest
        else aux poem (line :: verse) rest
  in
  aux [] [] lines

let rec transpose = function
  | [] | [] :: _ -> []
  | rows -> List.map List.hd rows :: transpose (List.map List.tl rows)

let vec_add (x1, y1) (x2, y2) = (x1 + x2, y1 + y2)
let vec_sub (x1, y1) (x2, y2) = (x1 - x2, y1 - y2)