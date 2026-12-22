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
package org.allbinary.logic.visual.transform.info;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TransformInfoHttpContext extends TransformInfoHttp {
    public var logUtil_TransformInfoHttpContext : LogUtil;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(TransformInfoHttpContext);
        if (args.length == 3) {
            final databaseHashMap : HashMap<Dynamic, Dynamic> = args[0];
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[1];
            final pageContext : PageContext = args[2];
            super(databaseHashMap, propertiesHashMap, pageContext);
        this.logUtil_TransformInfoHttpContext = LogUtil.getInstance();
            this._newTransformInfoHttpContext0(databaseHashMap, propertiesHashMap, pageContext);
        }
        else if (args.length == 2) {
            final propertiesHashMap : HashMap<Dynamic, Dynamic> = args[0];
            final pageContext : PageContext = args[1];
            super(propertiesHashMap, pageContext);
        this.logUtil_TransformInfoHttpContext = LogUtil.getInstance();
            this._newTransformInfoHttpContext1(propertiesHashMap, pageContext);
        }
    }

    private function _newTransformInfoHttpContext0(databaseHashMap : HashMap<Dynamic, Dynamic>, propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("Database HashMap: ");
            stringBuffer.append(Std.string(databaseHashMap));
            stringBuffer.append("\nProperties HashMap: ");
            stringBuffer.append(Std.string(propertiesHashMap));
            this.logUtil_TransformInfoHttpContext.putF(Std.string(stringBuffer), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setStoreName(StringUtil.getInstance().EMPTY_STRING);
    }

    private function _newTransformInfoHttpContext1(propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            this.logUtil_TransformInfoHttpContext.putF("Properties HashMap: " + Std.string(propertiesHashMap), this, this.commonStrings.CONSTRUCTOR);
        }
        this.setStoreName(StringUtil.getInstance().EMPTY_STRING);
    }

    // throws Exception
    private function getPath() : String {
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(URLGLOBALS.getMainPath());
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH);
        stringBuffer.append(this.getStoreName());
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        return Std.string(stringBuffer);
    }

    // throws Exception
    public override function getTemplateFilePath() : AbPath {
        return new AbPath(this.getPath(), this.getTemplateFile());
    }

    // throws Exception
    public override function getObjectConfigFilePath() : AbPath {
        return new AbPath(this.getPath(), this.getObjectConfigFile());
    }

    // throws Exception
    public override function getDataFilePath() : AbPath {
        return new AbPath(this.getPath(), this.getDataFile());
    }

}

