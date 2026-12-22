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
package taghelpers.transform.info;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import javax.servlet.jsp.PageContext;
import admin.taghelpers.ModifyTable;
import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface;
import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class TransformInfoRequestHelper extends ModifyTable {
    public final logUtil : LogUtil;
    private var transformInfoInterface : TransformInfoHttpInterface;
    public function new(propertiesHashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.transformInfoInterface = new TransformInfoHttpStoreNoManipulation(propertiesHashMap, pageContext);
    }

    public override function update() : String {
        try {
            var success : String = "Updated Successfully";
            var hashMapData : HashMap<Dynamic, Dynamic> = this.transformInfoInterface.toHashMap();
            TransformInfoEntityBuilder.getInstance().update(hashMapData);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to update storefronts table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
    }

    public override function insert() : String {
        try {
            var success : String = "Added TransformInfo Successfully";
            var values : BasicArrayList = this.transformInfoInterface.toVector();
            TransformInfoEntityBuilder.getInstance().insert(values);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "insert()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to add storefronts table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error;
        }
    }

    public override function delete() : String {
        try {
            var success : String = "Delete Successfully";
            TransformInfoEntityBuilder.getInstance().delete((cast this.transformInfoInterface.getKey() : String));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to delete storefronts table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
    }

}

