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
package org.allbinary.logic.visual.theme;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.category.CategoryData;
import org.allbinary.business.category.CategoryFactoryInterface;
import org.allbinary.business.category.store.theme.StoreThemeCategoryFactory;
import org.allbinary.business.category.store.theme.StoreThemeCategoryInterface;
import org.allbinary.data.tree.category.CategoryLoaderFactory;
import org.allbinary.data.tree.category.CategoryLoaderInterface;
import org.allbinary.data.tree.dom.DomData;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlData;
import org.allbinary.logic.control.crypt.file.CryptFileReader;
import org.allbinary.logic.control.validate.ValidationInterface;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.io.path.PathUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.logic.visual.transform.info.CompositeTransformInfoInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail.CssStyleValidation;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class ThemeValidation implements ThemeInterface implements ValidationInterface implements DomNodeInterface implements CompositeTransformInfoInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    public var commonStrings : CommonStrings = CommonStrings.getInstance();
    private var transformInfoInterface : TransformInfoInterface;
    private var styleValidationInterface : ValidationInterface;
    private var themeName : String;
    private var themePreviewImageName : String;
    private var webAppAbPath : AbPath;
    private var categoryAbPath : AbPath;
    private var fileAbPath : AbPath = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(ThemeValidation);
        if (args.length == 3) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final cssStyleValidation : CssStyleValidation = args[1];
            final categoryThemePath : String = args[2];
            this._newThemeValidation0(transformInfoInterface, cssStyleValidation, categoryThemePath);
        }
        else if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "HashMap" : (args[1] == null || Std.isOfType(args[1], HashMap)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final hashMap : HashMap<Dynamic, Dynamic> = args[1];
            this._newThemeValidation1(transformInfoInterface, hashMap);
        }
        else if (args.length == 2) {
            final storeThemeCategoryInterface : StoreThemeCategoryInterface = args[0];
            final node : Node = args[1];
            this._newThemeValidation2(storeThemeCategoryInterface, node);
        }
    }

    private function _newThemeValidation0(transformInfoInterface : TransformInfoInterface, cssStyleValidation : CssStyleValidation, categoryThemePath : String) : Void {
        this.transformInfoInterface = transformInfoInterface;
        final pathData : AbPathData = AbPathData.getInstance();
        final pathUtil : PathUtil = PathUtil.getInstance();
        this.categoryAbPath = pathUtil.removeNameFromPath(categoryThemePath);
        this.themeName = pathData.getNameFromPath(categoryThemePath);
        this.styleValidationInterface = cssStyleValidation;
        this.init();
    }

    private function _newThemeValidation1(transformInfoInterface : TransformInfoInterface, hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.transformInfoInterface = transformInfoInterface;
        var categoryThemeAbPath : AbPath = new AbPath((cast hashMap.get(ThemeData.getInstance().PATH) : String), StringUtil.getInstance().EMPTY_STRING);
        final pathData : AbPathData = AbPathData.getInstance();
        final pathUtil : PathUtil = PathUtil.getInstance();
        this.categoryAbPath = pathUtil.removeNameFromPath(Std.string(categoryThemeAbPath));
        this.themeName = pathData.getNameFromPath(Std.string(categoryThemeAbPath));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("CategoryThemePath: ");
            stringBuffer.append(Std.string(categoryThemeAbPath));
            stringBuffer.append(" & CategoryPath: ");
            stringBuffer.append(Std.string(this.categoryAbPath));
            stringBuffer.append(" & ThemeName: ");
            stringBuffer.append(this.themeName);
            this.logUtil.putF("Http Request Constructor", this, Std.string(stringBuffer));
        }
        this.init();
    }

    private function _newThemeValidation2(storeThemeCategoryInterface : StoreThemeCategoryInterface, node : Node) : Void {
        this.transformInfoInterface = storeThemeCategoryInterface.getTransformInfoInterface();
        this.categoryAbPath = storeThemeCategoryInterface.getPath();
        var themeNameNode : Node = DomSearchHelper.getNode(ThemeData.getInstance().NAME, node.getChildNodes());
        var valueNode : Node = DomSearchHelper.getNode(DomData.VALUE, themeNameNode.getChildNodes());
        this.themeName = DomNodeHelper.getTextNodeValue(valueNode);
        var previewImageNameNode : Node = DomSearchHelper.getNode(ThemeData.getInstance().PREVIEW_IMAGE_NAME, node.getChildNodes());
        var previewImageNameValueNode : Node = DomSearchHelper.getNode(DomData.VALUE, previewImageNameNode.getChildNodes());
        this.themePreviewImageName = DomNodeHelper.getTextNodeValue(previewImageNameValueNode);
        this.webAppAbPath = storeThemeCategoryInterface.getWebAppPath();
        this.init_StoreThemeCategoryInterface(storeThemeCategoryInterface);
    }

    private function init(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            this.init_();
            return null;
        }
        if (args.length == 1) {
            this.init_StoreThemeCategoryInterface(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: init");
    }

    // throws Exception
    private function init_() : Void {
        var categoryFactoryInterface : CategoryFactoryInterface = new StoreThemeCategoryFactory(this.getTransformInfoInterface());
        var categoryLoaderInterface : CategoryLoaderInterface = CategoryLoaderFactory.getInstance(categoryFactoryInterface);
        var rootStoreThemeCategoryInterface : StoreThemeCategoryInterface = (cast categoryFactoryInterface.getRootInstance() : StoreThemeCategoryInterface);
        this.init_StoreThemeCategoryInterface(rootStoreThemeCategoryInterface);
    }

    // throws Exception
    private function init_StoreThemeCategoryInterface(storeThemeCategoryInterface : StoreThemeCategoryInterface) : Void {
        this.fileAbPath = new AbPath(Std.string(storeThemeCategoryInterface.getRootFilePath()) + Std.string(this.categoryAbPath), StringUtil.getInstance().EMPTY_STRING);
        this.webAppAbPath = storeThemeCategoryInterface.getWebAppPath();
    }

    // throws Exception
    public function getTransformInfoInterface() : TransformInfoInterface {
        return this.transformInfoInterface;
    }

    public function getName() : String {
        return this.themeName;
    }

    public function getPreviewImageName() : String {
        return this.themePreviewImageName;
    }

    public function getPreviewImagePath() : String {
        return Std.string(this.webAppAbPath) + Std.string(this.categoryAbPath);
    }

    public function getPath() : String {
        return Std.string(this.categoryAbPath);
    }

    // throws Exception
    public function getCssStyleValidation() : CssStyleValidation {
        if (this.styleValidationInterface == null) {
            var cssStyleFileAbPath : AbPath = new AbPath(Std.string(this.fileAbPath), this.themeName + jre.lang.JavaField.text(AbPathData.getInstance().EXTENSION_SEP) + jre.lang.JavaField.text(CategoryData.getInstance().UNCRYPTED_EXTENSION));
            var cryptFileReader : CryptFileReader = new CryptFileReader(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION);
            var document : Document = DomDocumentHelper.create(cryptFileReader.get(cssStyleFileAbPath));
            this.styleValidationInterface = new CssStyleValidation(document);
        }
        return (cast this.styleValidationInterface : CssStyleValidation);
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        try {
            var isValid : Null<Bool> = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            if (!StringValidationUtil.getInstance().isValidRequired(Std.string(this.categoryAbPath), AbSqlData.MINSTRING, AbSqlData.MAXSTRING)) {
                isValid = false;
            }
            if (!StringValidationUtil.getInstance().isValidRequired(this.themeName, AbSqlData.MINSTRING, AbSqlData.MAXSTRING)) {
                isValid = false;
            }
            if (!jre.lang.JavaObject.booleanValue(this.getCssStyleValidation().isValid())) {
                isValid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW)) {
                this.logUtil.putF("End: " + isValid, this, this.commonStrings.IS_VALID);
            }
            return isValid;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
    }

    public function validationInfo(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.validationInfo_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: validationInfo");
    }

    public function validationInfo_() : String {
        try {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("Theme Validation Error");
            return Std.string(stringBuffer);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR)) {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
    }

    public function toValidationInfoDoc() : Document {
        return null;
    }

    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    public function getKey() : Any {
        return (cast this.getName() : Any);
    }

    public function toVector(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toVector_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toVector");
    }

    public function toVector_() : BasicArrayList {
        var vector : BasicArrayList = new BasicArrayListD();
        vector.add(this.getName());
        vector.add(this.getPath());
        vector.add(this.getPreviewImageName());
        vector.add(this.getPreviewImagePath());
        return vector;
    }

    public function toHashMap(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toHashMap_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toHashMap");
    }

    public function toHashMap_() : HashMap<Dynamic, Dynamic> {
        var themeData : ThemeData = ThemeData.getInstance();
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        hashMap.put(themeData.NAME, this.getName());
        hashMap.put(themeData.PATH, this.getPath());
        hashMap.put(themeData.PREVIEW_IMAGE_NAME, this.getPreviewImageName());
        hashMap.put(themeData.PREVIEW_IMAGE_PATH, this.getPreviewImagePath());
        return hashMap;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var node : Node = ModDomHelper.createNameValueNodes(document, ThemeData.getInstance().NAME, this.toHashMap());
        var domNodeInterface : DomNodeInterface = (cast this.getCssStyleValidation() : DomNodeInterface);
        node.appendChild(domNodeInterface.toXmlNode(document));
        return node;
    }

}

