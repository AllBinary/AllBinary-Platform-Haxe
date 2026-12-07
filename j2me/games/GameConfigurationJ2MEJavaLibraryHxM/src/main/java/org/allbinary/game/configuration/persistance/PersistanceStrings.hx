/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
package org.allbinary.game.configuration.persistance;


#if cpp
@:cppFileCode('#include <mutex>')
#end
class PersistanceStrings {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new PersistanceStrings();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : PersistanceStrings;
    private static function get_instance() : PersistanceStrings { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : PersistanceStrings
    #else
    private static final instance : PersistanceStrings = new PersistanceStrings()
    #end
    ;
    public static function getInstance() : PersistanceStrings {
        return PersistanceStrings.instance;
    }

    public final SAVING : String = "Saving: ";
    public final NUMBER_OF_RECORDS : String = "Number of records: ";
    public final LOADING_ID : String = "Loading data with id: ";
    public final LOAD_ALL : String = "loadAll";
    public final DELETING_WITH_ID : String = "Deleting data with id: ";
    public final CLOSING_RECORDSTORE : String = "Closing RecordStore";
    public final NOT_SAVING : String = "Not Saving: ";
    public final ERROR_LOADING : String = "Error Loading gameActionInput: ";
    public final ERROR_LOADING_ID : String = "Error Loading id: ";
    public final ID : String = " id: ";
    public final GAME_ACTION_INPUT : String = " GameActionInput: ";
    public function new() {
    }
}

