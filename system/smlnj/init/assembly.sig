(* assembly.sig
 *
 * COPYRIGHT (c) 2019 The Fellowship of SML/NJ (https://smlnj.org)
 * All rights reserved.
 *
 * ASSEMBLYBOXED describes the records allocated by AllocGlobals in
 * runtime/kernel/globals.c. Keep the order of its value specifications
 * in sync with CStruct and RunVec. The wrappers in target64-core.sml
 * give these operations their polymorphic ASSEMBLY types.
 *)

signature ASSEMBLY =
  sig
    type object
    datatype 'a option = NONE | SOME of 'a

    structure A :
      sig
        type c_function
        type word8array = PrimTypes.word8array
        eqtype real64array

        val array : int * 'a -> 'a array
        val bind_cfun : (string * string) -> c_function
        val callc : (c_function * 'a) -> 'c
        val create_b : int -> word8array
        val create_r : int -> real64array
        val create_s : int -> string
        val create_v : int * 'a list -> 'a vector
        val floor : real -> int
        val scalb : real * int -> real
      end

    exception Div
    exception Overflow
    exception SysErr of (string * int option)

    val profCurrent : int ref
    val pstruct : object ref
    val sighandler : ((int * int * unit cont) -> unit cont) ref
    val vector0 : 'a vector
end


signature ASSEMBLYBOXED =
  sig
    type object
    datatype 'a option = NONE | SOME of 'a
    structure A :
      sig
        type c_function
        type word8array = PrimTypes.word8array
        eqtype real64array

        val array : object -> object
        val bind_cfun : object -> object
        val callc : object -> object
        val create_b : object -> word8array
        val create_r : object -> real64array
        val create_s : object -> string
        val create_v : object -> object
        val floor : object -> object
        val scalb : object -> object
      end

    exception Div
    exception Overflow
    exception SysErr of (string * int option)

    val profCurrent : int ref
    val pstruct : object ref
    val sighandler : ((int * int * unit cont) -> unit cont) ref
    val vector0 : object vector
end

