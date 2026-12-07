/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot 
 *   
 */
// Generated Code Do Not Modify
package org.allbinary.logic.io.file;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class CommonDataFileStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new CommonDataFileStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : CommonDataFileStrings;
    private static function get_instance() : CommonDataFileStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : CommonDataFileStrings
    #else
    private static final instance : CommonDataFileStrings = new CommonDataFileStrings()
    #end
    ;
    public static function getInstance() : CommonDataFileStrings {
        return CommonDataFileStrings.instance;
    }

    public final XML : String = "xml";
    public final _XML : String = ".xml";
    public final JSON : String = "json";
    public final _JSON : String = ".json";
    public final XSL : String = "xsl";
    public final _XSL : String = ".xsl";
    public final JAVA : String = "java";
    public final _JAVA : String = ".java";
    public final KT : String = "kt";
    public final _KT : String = ".kt";
    public final TS : String = "ts";
    public final _TS : String = ".ts";
    public final JS : String = "js";
    public final _JS : String = ".js";
    public final CPP : String = "cpp";
    public final _CPP : String = ".cpp";
    public final H : String = "h";
    public final _H : String = ".h";
    public final PY : String = "py";
    public final _PY : String = ".py";
    public final GO : String = "go";
    public final _GO : String = ".go";
    public final CS : String = "cs";
    public final _CS : String = ".cs";
    public final ADB : String = "adb";
    public final _ADB : String = ".adb";
    public final ADS : String = "ads";
    public final _ADS : String = ".ads";
    public final ADA : String = "ada";
    public final _ADA : String = ".ada";
    public final RUST : String = "rs";
    public final _RUST : String = ".rs";
    public final C : String = "c";
    public final _C : String = ".c";
    public final CSHARP : String = "cs";
    public final _CSHARP : String = ".cs";
    public final ERL : String = "erl";
    public final _ERL : String = ".erl";
    public final HS : String = "hs";
    public final _HS : String = ".hs";
    public final HX : String = "hx";
    public final _HX : String = ".hx";
    public final LUA : String = "lua";
    public final _LUA : String = ".lua";
    public final PAS : String = "pas";
    public final _PAS : String = ".pas";
    public final ML : String = "ml";
    public final _ML : String = ".ml";
    public final PL : String = "pl";
    public final _PL : String = ".pl";
    public final RB : String = "rb";
    public final _RB : String = ".rb";
    public final ZIG : String = "zig";
    public final _ZIG : String = ".zig";
    public final PM : String = "pm";
    public final _PM : String = ".pm";
    public final KTS : String = "kts";
    public final _KTS : String = ".kts";
    public final CBL : String = "cbl";
    public final _CBL : String = ".cbl";
    public final COB : String = "cob";
    public final _COB : String = ".cob";
    public final F90 : String = "f90";
    public final _F90 : String = ".f90";
    public final F : String = "f";
    public final _F : String = ".f";
    public final DART : String = "dart";
    public final _DART : String = ".dart";
    public final EX : String = "ex";
    public final _EX : String = ".ex";
    public final EXS : String = "exs";
    public final _EXS : String = ".exs";
    public final M : String = "m";
    public final _M : String = ".m";
    public final SWIFT : String = "swift";
    public final _SWIFT : String = ".swift";
    public final ASM : String = "asm";
    public final _ASM : String = ".asm";
    public final S : String = "s";
    public final _S : String = ".s";
    public final NIM : String = "nim";
    public final _NIM : String = ".nim";
    public final VALA : String = "vala";
    public final _VALA : String = ".vala";
    public final LISP : String = "lisp";
    public final _LISP : String = ".lisp";
    public final RKT : String = "rkt";
    public final _RKT : String = ".rkt";
    public final SCM : String = "scm";
    public final _SCM : String = ".scm";
    public final AS : String = "as";
    public final _AS : String = ".as";
    public final OBX : String = "obx";
    public final _OBX : String = ".obx";
    public final SCALA : String = "scala";
    public final _SCALA : String = ".scala";
    public final GROOVY : String = "groovy";
    public final _GROOVY : String = ".groovy";
    public final JL : String = "jl";
    public final _JL : String = ".jl";
    public final TCL : String = "tcl";
    public final _TCL : String = ".tcl";
    public final WREN : String = "wren";
    public final _WREN : String = ".wren";
    public final JANET : String = "janet";
    public final _JANET : String = ".janet";
    public final GR : String = "gr";
    public final _GR : String = ".gr";
    public final ELM : String = "elm";
    public final _ELM : String = ".elm";
    public final KOTLIN : String = "kotlin";
    public final TYPESCRIPT : String = "typescript";
    public final JAVASCRIPT : String = "javascript";
    public final C_PLUS_PLUS : String = "c++";
    public final PYTHON : String = "python";
    public final C_SHARP : String = "c#";
    public final RUST_NAME : String = "rust";
    public final RUBY : String = "ruby";
    public final PERL : String = "perl";
    public final OBJECT_PASCAL : String = "objectpascal";
    public final OCAML : String = "ocaml";
    public final HASKELL : String = "haskell";
    public final HAXE : String = "haxe";
    public final ERLANG : String = "erlang";
    public final COBOL : String = "cobol";
    public final FORTRAN : String = "fortran";
    public final ELIXIR : String = "elixir";
    public final OBJECTIVE_C : String = "objective-c";
    public final RACKET : String = "racket";
    public final SCHEME : String = "scheme";
    public final ACTIONSCRIPT : String = "actionscript";
    public final OBERON_PLUS : String = "oberon+";
    public final JULIA : String = "julia";
    public final GRAIN : String = "grain";
    public final CPLUSPLUS : String = "cplusplus";
    public final GOLANG : String = "golang";
    public final CSHARP_ALIAS : String = "csharp";
    public final C23 : String = "c23";
    public final PASCAL : String = "pascal";
    public final OBJECT_PASCAL_ALIAS : String = "object pascal";
    public final OBJC : String = "objc";
    public final OBJECTIVE_C_ALIAS : String = "objectivec";
    public final ASSEMBLY : String = "assembly";
    public final COMMON_LISP : String = "common lisp";
    public final OBERON : String = "oberon";
    public final OBERON_PLUS_ALIAS : String = "oberonplus";
    public final KT_SHORT_NAME : String = "Kt";
    public final TS_SHORT_NAME : String = "Ts";
    public final JS_SHORT_NAME : String = "Js";
    public final CPP_SHORT_NAME : String = "Cpp";
    public final PY_SHORT_NAME : String = "Py";
    public final GO_SHORT_NAME : String = "Go";
    public final CS_SHORT_NAME : String = "Cs";
    public final ADA_SHORT_NAME : String = "Ada";
    public final RUST_SHORT_NAME : String = "Rust";
    public final LUA_SHORT_NAME : String = "Lua";
    public final C_SHORT_NAME : String = "C";
    public final ZIG_SHORT_NAME : String = "Zig";
    public final RB_SHORT_NAME : String = "Rb";
    public final PL_SHORT_NAME : String = "Pl";
    public final PAS_SHORT_NAME : String = "Pas";
    public final ML_SHORT_NAME : String = "Ml";
    public final HS_SHORT_NAME : String = "Hs";
    public final HX_SHORT_NAME : String = "Hx";
    public final ERL_SHORT_NAME : String = "Erl";
    public final CBL_SHORT_NAME : String = "Cbl";
    public final F90_SHORT_NAME : String = "F90";
    public final DART_SHORT_NAME : String = "Dart";
    public final EX_SHORT_NAME : String = "Ex";
    public final OBJC_SHORT_NAME : String = "ObjC";
    public final SWIFT_SHORT_NAME : String = "Swift";
    public final ASM_SHORT_NAME : String = "Asm";
    public final NIM_SHORT_NAME : String = "Nim";
    public final VALA_SHORT_NAME : String = "Vala";
    public final LISP_SHORT_NAME : String = "Lisp";
    public final RKT_SHORT_NAME : String = "Rkt";
    public final SCM_SHORT_NAME : String = "Scm";
    public final AS_SHORT_NAME : String = "As";
    public final OBX_SHORT_NAME : String = "Obx";
    public final SCALA_SHORT_NAME : String = "Scala";
    public final GROOVY_SHORT_NAME : String = "Groovy";
    public final JL_SHORT_NAME : String = "Jl";
    public final TCL_SHORT_NAME : String = "Tcl";
    public final WREN_SHORT_NAME : String = "Wren";
    public final JANET_SHORT_NAME : String = "Janet";
    public final GR_SHORT_NAME : String = "Gr";
    public final ELM_SHORT_NAME : String = "Elm";
    public final UNCRYPTED_EXTENSION : String;
    public final ENCRYPTED_EXTENSION : String = "abd";
    public function new() {
        this.UNCRYPTED_EXTENSION = this.XML;
    }
}

