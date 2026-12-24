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
package org.allbinary.business.category.properties.root.store.theme;

import jre.util.HashMap;
//import javax.servlet.http.HttpServletRequest;
import org.allbinary.business.category.properties.root.store.RootStoreCategoryProperties;
import org.allbinary.business.context.modules.storefront.StoreFrontFactory;
import org.allbinary.business.context.modules.storefront.StoreFrontInterface;
import org.allbinary.globals.FREEBLISKET_PATH_GLOBALS;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Node;

class RootStoreThemeCategoryProperties extends RootStoreCategoryProperties {
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(RootStoreThemeCategoryProperties);
        if (args.length == 1) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            super(transformInfoInterface);
            this._newRootStoreThemeCategoryProperties0(transformInfoInterface);
        }
        else if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "AbPath" : (args[1] == null || Std.isOfType(args[1], AbPath)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final abPath : AbPath = args[1];
            super(transformInfoInterface, abPath);
            this._newRootStoreThemeCategoryProperties1(transformInfoInterface, abPath);
        }
        else if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "Node" : (args[1] == null || Std.isOfType(args[1], Node)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final node : Node = args[1];
            super(transformInfoInterface, node);
            this._newRootStoreThemeCategoryProperties2(transformInfoInterface, node);
        }
        else if (args.length == 2) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final categoryPropertiesHashMap : HashMap<Dynamic, Dynamic> = args[1];
            super(transformInfoInterface, categoryPropertiesHashMap);
            this._newRootStoreThemeCategoryProperties3(transformInfoInterface, categoryPropertiesHashMap);
        }
    }

    private function _newRootStoreThemeCategoryProperties0(transformInfoInterface : TransformInfoInterface) : Void {
    }

    private function _newRootStoreThemeCategoryProperties1(transformInfoInterface : TransformInfoInterface, abPath : AbPath) : Void {
    }

    private function _newRootStoreThemeCategoryProperties2(transformInfoInterface : TransformInfoInterface, node : Node) : Void {
    }

    private function _newRootStoreThemeCategoryProperties3(transformInfoInterface : TransformInfoInterface, categoryPropertiesHashMap : HashMap<Dynamic, Dynamic>) : Void {
    }

    // throws Exception
    public override function initPath() : Void {
        var transformInfoHttpStoreInterface : TransformInfoHttpStoreInterface = (cast this.transformInfoInterface : TransformInfoHttpStoreInterface);
        var storeFrontInterface : StoreFrontInterface = StoreFrontFactory.getInstance(transformInfoHttpStoreInterface.getStoreName());
        var stringBuffer : StringMaker = new StringMaker();
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append(storeFrontInterface.getName());
        stringBuffer.append(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append(FREEBLISKET_PATH_GLOBALS.getInstance().THEMEPATH);
        var abPath : AbPath = new AbPath(Std.string(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
        var httpServletRequest : HttpServletRequest = (cast transformInfoHttpStoreInterface.getPageContext().getRequest() : HttpServletRequest);
        this.webAppAbPath = new AbPath(httpServletRequest.getContextPath() + Std.string(abPath), StringUtil.getInstance().EMPTY_STRING);
        this.setRootFilePath_AbPath(new AbPath(URLGLOBALS.getMainPath() + Std.string(abPath), StringUtil.getInstance().EMPTY_STRING));
    }

}

