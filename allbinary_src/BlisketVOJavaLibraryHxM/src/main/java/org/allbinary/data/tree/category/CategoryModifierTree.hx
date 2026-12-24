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

import org.allbinary.business.category.CategoryFactoryInterface;
import org.allbinary.business.category.CategoryInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.directory.Directory;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CategoryModifierTree extends CategoryPrivateTree implements CategoryModifierTreeInterface {
    public final logUtil_CategoryModifierTree : LogUtil;
    public final commonStrings : CommonStrings;
    private final directory : Directory;
    public function new(categoryFactoryInterface : CategoryFactoryInterface) {
        super(categoryFactoryInterface);
        this.logUtil_CategoryModifierTree = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.directory = Directory.getInstance();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
            this.logUtil_CategoryModifierTree.putF(this.commonStrings.START, this, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)");
        }
    }

    // synchronized
    public function insert(parentCategoryInterface : CategoryInterface, newChildCategoryInterface : CategoryInterface) : Void {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
                this.logUtil_CategoryModifierTree.putF("Inserting", this, "insert()");
            }
            if (jre.lang.JavaObject.booleanValue(parentCategoryInterface.isValid())) {
                parentCategoryInterface.addChild(newChildCategoryInterface);
                var directoryToBeCreatedAbPath : AbPath = new AbPath(Std.string(newChildCategoryInterface.getRootFilePath()) + Std.string(newChildCategoryInterface.getPath()), StringUtil.getInstance().EMPTY_STRING);
                this.directory.create_AbPath(directoryToBeCreatedAbPath);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
                    this.logUtil_CategoryModifierTree.putF("Saving", this, "insert()");
                }
                this.save(parentCategoryInterface);
                this.save(newChildCategoryInterface);
            } else {
                throw new jre.lang.JavaException("Will Not Add Null Category");
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryModifierTree.put(this.commonStrings.FAILURE, this, "insert", e);
            }
        }
    }

    public override function delete(...args : Dynamic) : Dynamic {
        if (args.length == 2 && (args[0] == null || Std.isOfType(args[0], CategoryInterface)) && (args[1] == null || Std.isOfType(args[1], CategoryInterface))) {
            this.delete_CategoryInterface_CategoryInterface(args[0], args[1]);
            return null;
        }
        return super.delete(...args);
    }

    // synchronized
    public function delete_CategoryInterface_CategoryInterface(parentCategoryInterface : CategoryInterface, existingChildCategoryInterface : CategoryInterface) : Void {
        try {
            if (jre.lang.JavaObject.booleanValue(parentCategoryInterface.isValid())) {
                parentCategoryInterface.addChild(existingChildCategoryInterface);
                var directoryToBeDeletedAbPath : AbPath = new AbPath(Std.string(existingChildCategoryInterface.getRootFilePath()) + Std.string(existingChildCategoryInterface.getPath()), StringUtil.getInstance().EMPTY_STRING);
                this.delete(existingChildCategoryInterface);
                parentCategoryInterface.removeChild(existingChildCategoryInterface);
                this.save(parentCategoryInterface);
                this.directory.remove_AbPath(directoryToBeDeletedAbPath);
            } else {
                throw new jre.lang.JavaException("Will Not Add Null Category");
            }
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING)) {
                this.logUtil_CategoryModifierTree.put(this.commonStrings.FAILURE, this, this.commonStrings.delete, e);
            }
        }
    }

}

