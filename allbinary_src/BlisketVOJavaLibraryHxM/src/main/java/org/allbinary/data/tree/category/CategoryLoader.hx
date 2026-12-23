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
package org.allbinary.data.tree.category;

import org.allbinary.business.category.CategoryData;
import org.allbinary.business.category.CategoryFactoryInterface;
import org.allbinary.business.category.CategoryInterface;
import org.allbinary.business.category.properties.CategoryProperties;
import org.allbinary.business.category.properties.CategoryPropertiesInterface;
import org.allbinary.data.tree.dom.DomSearchHelper;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.crypt.file.CryptFileReader;
import org.allbinary.logic.io.file.AbFile;
import org.allbinary.logic.io.path.AbPath;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CategoryLoader extends CategoryModifierTree implements CategoryLoaderInterface {
    public final logUtil_CategoryLoader : LogUtil;
    public function new(categoryFactoryInterface : CategoryFactoryInterface) {
        super(categoryFactoryInterface);
        this.logUtil_CategoryLoader = LogUtil.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
            this.logUtil_CategoryLoader.putF(this.commonStrings.START, this, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)");
        }
    }

    // synchronized
    public function getDoc(categoryInterface : CategoryInterface) : Document {
        try {
            if (categoryInterface.getProperties().getPath(categoryInterface.getHierarchy()) != null) {
                if (categoryInterface.getHierarchy().getLevel() == 1) {
                    var rootAbFile : AbFile = AbFile.createAbFileFromAbPath(categoryInterface.getRootFilePath());
                    if (!rootAbFile.isDirectory()) {
                        rootAbFile.mkdirs();
                        if (!rootAbFile.isDirectory()) {
                            throw new jre.lang.JavaException("Could Not Create Directory");
                        }
                        this.save(categoryInterface);
                    }
                }
                var fileAbPath : AbPath = categoryInterface.getFilePath();
                var cryptFileReader : CryptFileReader = new CryptFileReader(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION);
                var document : Document = DomDocumentHelper.create(cryptFileReader.get(fileAbPath));
                return document;
            } else {
                throw new jre.lang.JavaException("Null Category");
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                try {
                    categoryInterface.log();
                } catch (e2 : haxe.Exception) {
                    this.logUtil_CategoryLoader.put("Could Not Log Category", this, "getDoc", e);
                }
                this.logUtil_CategoryLoader.put(this.commonStrings.FAILURE, this, "getDoc", e);
            }
            return null;
        }
    }

    public function get(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], CategoryInterface))) {
            return this.get_CategoryInterface(args[0]);
        }
        if (args.length == 1) {
            return this.get_Document(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: get");
    }

    // synchronized
    public function get_CategoryInterface(categoryInterface : CategoryInterface) : CategoryInterface {
        try {
            var document : Document = this.getDoc(categoryInterface);
            var categoryNode : Node = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes());
            return this.addProperties(categoryInterface, categoryNode.getChildNodes());
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
    }

    // synchronized
    public function get_Document(document : Document) : CategoryInterface {
        try {
            var categoryNode : Node = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes());
            var loadedCategoryInterface : CategoryInterface = this.categoryFactoryInterface.getRootInstanceFromNode(categoryNode);
            return this.addProperties(loadedCategoryInterface, categoryNode.getChildNodes());
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
    }

    public function getAll(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], CategoryInterface))) {
            return this.getAll_CategoryInterface(args[0]);
        }
        if (args.length == 1) {
            return this.getAll_Document(args[0]);
        }
        if (args.length == 2) {
            return this.getAll_CategoryInterface_NodeList(args[0], args[1]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getAll");
    }

    // synchronized
    public function getAll_CategoryInterface(categoryInterface : CategoryInterface) : CategoryInterface {
        try {
            var document : Document = this.getDoc(categoryInterface);
            return this.getAll(document);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
    }

    // synchronized
    private function getAll_Document(document : Document) : CategoryInterface {
        try {
            var categoryNode : Node = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes());
            var loadedCategoryInterface : CategoryInterface = this.categoryFactoryInterface.getRootInstanceFromNode(categoryNode);
            return this.addProperties(loadedCategoryInterface, categoryNode.getChildNodes());
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
    }

    // synchronized
    private function getAll_CategoryInterface_NodeList(parentCategoryInterface : CategoryInterface, categoryNodeList : NodeList) : CategoryInterface {
        try {
            if (categoryNodeList != null) {
                for (index in 0...categoryNodeList.getLength()) {
                    var categoryNode : Node = categoryNodeList.item(index);
                    if (categoryNode != null && jre.lang.JavaObject.compareTo(categoryNode.getNodeName(), CategoryData.getInstance().NAME) == 0) {
                        var categoryInterface : CategoryInterface = (cast this.categoryFactoryInterface.getInstanceFor(parentCategoryInterface.getHierarchy().getRoot(), parentCategoryInterface, categoryNode) : CategoryInterface);
                        parentCategoryInterface.addChild(categoryInterface);
                    }
                }
            }
            return parentCategoryInterface;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
    }

    // synchronized
    private function addProperties(loadedCategoryInterface : CategoryInterface, categoryNodeList : NodeList) : CategoryInterface {
        try {
            if (categoryNodeList != null) {
                for (index in 0...categoryNodeList.getLength()) {
                    var categoryNode : Node = categoryNodeList.item(index);
                    if (categoryNode != null && jre.lang.JavaObject.compareTo(categoryNode.getNodeName(), CategoryData.getInstance().NAME) == 0) {
                        var categoryPropertiesInterface : CategoryPropertiesInterface = (cast new CategoryProperties(categoryNode) : CategoryPropertiesInterface);
                        loadedCategoryInterface.addChildProperty(categoryPropertiesInterface);
                    }
                }
            }
            return loadedCategoryInterface;
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryLoader.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
    }

}

