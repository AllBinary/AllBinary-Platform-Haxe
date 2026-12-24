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
package org.allbinary.business.category.properties.root.store;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import javax.servlet.http.HttpServletRequest;
import org.allbinary.business.category.CategoryData;
import org.allbinary.business.category.CategoryUtil;
import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface;
import org.allbinary.business.category.properties.CategoryPropertiesInterface;
import org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface;
import org.allbinary.business.context.modules.storefront.StoreFrontFactory;
import org.allbinary.business.context.modules.storefront.StoreFrontInterface;
import org.allbinary.globals.URLGLOBALS;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class RootStoreCategoryProperties implements RootCategoryPropertiesInterface implements CategoryPropertiesInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var pathData : AbPathData = AbPathData.getInstance();
    private var fileAbPath : AbPath = null;
    private var abPath : AbPath;
    private var category : String;
    private var isRealRootField : Bool;
    public var webAppAbPath : AbPath = null;
    public var transformInfoInterface : TransformInfoInterface;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(RootStoreCategoryProperties);
        if (args.length == 1) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            this._newRootStoreCategoryProperties0(transformInfoInterface);
        }
        else if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "AbPath" : (args[1] == null || Std.isOfType(args[1], AbPath)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final categoryAbPath : AbPath = args[1];
            this._newRootStoreCategoryProperties1(transformInfoInterface, categoryAbPath);
        }
        else if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "Node" : (args[1] == null || Std.isOfType(args[1], Node)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final node : Node = args[1];
            this._newRootStoreCategoryProperties2(transformInfoInterface, node);
        }
        else if (args.length == 2) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final categoryPropertiesHashMap : HashMap<Dynamic, Dynamic> = args[1];
            this._newRootStoreCategoryProperties3(transformInfoInterface, categoryPropertiesHashMap);
        }
    }

    private function _newRootStoreCategoryProperties0(transformInfoInterface : TransformInfoInterface) : Void {
        this.transformInfoInterface = transformInfoInterface;
        this.abPath = AbPath.createAbPath();
        this.category = CategoryData.getInstance().ROOTCATEGORY;
        this.isRealRootField = true;
        this.initPath();
        this.log();
    }

    private function _newRootStoreCategoryProperties1(transformInfoInterface : TransformInfoInterface, categoryAbPath : AbPath) : Void {
        this.transformInfoInterface = transformInfoInterface;
        this.abPath = categoryAbPath;
        this.category = this.pathData.getNameFromPath(Std.string(categoryAbPath));
        if (StringValidationUtil.getInstance().isEmpty(this.category)) {
            this.isRealRootField = true;
            this.category = CategoryData.getInstance().ROOTCATEGORY;
        }
        this.initPath();
        this.log();
    }

    private function _newRootStoreCategoryProperties2(transformInfoInterface : TransformInfoInterface, node : Node) : Void {
        this.transformInfoInterface = transformInfoInterface;
        final categoryPath : String = CategoryUtil.getNameFromNode(node);
        this.abPath = new AbPath(categoryPath, StringUtil.getInstance().EMPTY_STRING);
        this.category = this.pathData.getNameFromPath(categoryPath);
        if (StringValidationUtil.getInstance().isEmpty(this.category)) {
            this.isRealRootField = true;
            this.category = CategoryData.getInstance().ROOTCATEGORY;
        }
        this.initPath();
        this.log();
    }

    private function _newRootStoreCategoryProperties3(transformInfoInterface : TransformInfoInterface, categoryPropertiesHashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.transformInfoInterface = transformInfoInterface;
        final categoryPath : String = (cast categoryPropertiesHashMap.get(CategoryData.getInstance().NAME) : String);
        this.abPath = new AbPath(categoryPath, StringUtil.getInstance().EMPTY_STRING);
        this.category = this.pathData.getNameFromPath(categoryPath);
        if (StringValidationUtil.getInstance().isEmpty(this.category)) {
            this.isRealRootField = true;
            this.category = CategoryData.getInstance().ROOTCATEGORY;
        }
        this.initPath();
        this.log();
    }

    // throws Exception
    public function initPath() : Void {
        final transformInfoHttpStoreInterface : TransformInfoHttpInterface = (cast this.transformInfoInterface : TransformInfoHttpInterface);
        final storeFrontInterface : StoreFrontInterface = StoreFrontFactory.getInstance(transformInfoHttpStoreInterface.getStoreName());
        final postPath : String = storeFrontInterface.getCurrentHostNamePath() + storeFrontInterface.getCategoryPath();
        final httpServletRequest : HttpServletRequest = (cast transformInfoHttpStoreInterface.getPageContext().getRequest() : HttpServletRequest);
        this.webAppAbPath = new AbPath(httpServletRequest.getContextPath() + postPath, StringUtil.getInstance().EMPTY_STRING);
        this.setRootFilePath_AbPath(new AbPath(URLGLOBALS.getMainPath() + postPath, StringUtil.getInstance().EMPTY_STRING));
    }

    public function isRealRoot() : Bool {
        return this.isRealRootField;
    }

    public function isRoot() : Bool {
        return true;
    }

    public function getKey() : Any {
        return (cast this.getValue() : Any);
    }

    public function setPath(path : AbPath) : Void {
        this.abPath = path;
    }

    public function setRootFilePath(...args : Dynamic) : Dynamic {
        if (args.length == 1) {
            this.setRootFilePath_AbPath(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: setRootFilePath");
    }

    public function setRootFilePath_AbPath(value : AbPath) : Void {
        this.fileAbPath = value;
    }

    public function getRootFilePath() : AbPath {
        return this.fileAbPath;
    }

    public function getValue() : String {
        return this.category;
    }

    // throws Exception
    public function getWebAppPath() : AbPath {
        return this.webAppAbPath;
    }

    public function getPath(categoryHierarchyInterface : CategoryHierarchyInterface) : AbPath {
        return this.abPath;
    }

    public function getFileName() : String {
        return this.getValue() + AbPathData.getInstance().EXTENSION_SEP + CategoryData.getInstance().UNCRYPTED_EXTENSION;
    }

    public function setValue(value : String) : Void {
        this.category = value;
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        return true;
    }

    public function toHashMap(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toHashMap_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toHashMap");
    }

    public function toHashMap_() : HashMap<Dynamic, Dynamic> {
        final categoryHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        categoryHashMap.put(CategoryData.getInstance().NAME, this.getValue());
        return categoryHashMap;
    }

    public function toVector(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toVector_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toVector");
    }

    public function toVector_() : BasicArrayList {
        var categoryVector : BasicArrayList = new BasicArrayListD();
        categoryVector.add(this.getValue());
        return categoryVector;
    }

    // throws Exception
    public function toValidationInfoDoc() : Document {
        return null;
    }

    // throws Exception
    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    public function validationInfo(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.validationInfo_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: validationInfo");
    }

    // throws Exception
    public function validationInfo_() : String {
        return null;
    }

    public function log() : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
            this.logUtil.putF(Std.string(new StringMaker().append("filePath = ").append(Std.string(this.fileAbPath)).append("\npath = ").append(Std.string(this.abPath)).append("\ncategory = ").append(this.category)), this, "log()");
        }
    }

}

