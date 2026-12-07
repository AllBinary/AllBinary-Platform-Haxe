/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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
package org.allbinary.graphics.form;

import org.allbinary.graphics.displayable.DisplayInfoSingleton;
import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class FormTypeFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new FormTypeFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : FormTypeFactory;
    private static function get_instance() : FormTypeFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : FormTypeFactory
    #else
    private static final instance : FormTypeFactory = new FormTypeFactory()
    #end
    ;
    public static function getInstance() : FormTypeFactory {
        return FormTypeFactory.instance;
    }

    public final UNK : String = "Unknown FormType";
    public final NULL_FORM_TYPE : FormType = new FormType(StringUtil.getInstance().NULL_STRING);
    public final TEMP_HORIZONTAL_FORM : FormType = new FormType("TempHorizontal");
    public final HORIZONTAL_FORM : FormType = new FormType("Horizontal");
    public final VERTICAL_CENTER_FORM : FormType = new FormType("Vertical");
    public function getFormType() : FormType {
        var displayInfo : DisplayInfoSingleton = DisplayInfoSingleton.getInstance();
        var formType : FormType = null;
        if (displayInfo.isPortrait()) {
            formType = this.VERTICAL_CENTER_FORM;
        } else {
            formType = this.HORIZONTAL_FORM;
        }
        return formType;
    }

    public function new() {
    }
}

