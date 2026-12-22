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
package org.allbinary.logic.control.workflow;

import jre.lang.reflect.Method;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class StoreWorkFlowWrapper extends WorkFlowWrapper {
    public final logUtil_StoreWorkFlowWrapper : LogUtil;
    public function new(anyType : Any) {
        super(anyType);
        this.logUtil_StoreWorkFlowWrapper = LogUtil.getInstance();
    }

    // throws Exception
    public override function getStoreName() : String {
        try {
            var helperClass : Class<Dynamic> = std.Type.getClass(this.getWorkFlowObject());
            var method : Method = jre.lang.JavaClass.getMethod(helperClass, "getStoreName");
            var result : String = (cast method.invoke(this.getWorkFlowObject(), null) : String);
            return result;
        } catch (e : haxe.Exception) {
            var error : String = "Reflection Exception";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                final commonStrings : CommonStrings = CommonStrings.getInstance();
                this.logUtil_StoreWorkFlowWrapper.put(commonStrings.EXCEPTION, this, "getStoreName()", e);
            }
            throw new jre.lang.JavaException(error);
        }
    }

}

