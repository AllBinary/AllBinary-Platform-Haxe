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
package admin.taghelpers;

import jre.util.HashMap;
//import javax.servlet.jsp.PageContext;
import org.allbinary.data.tables.workflow.WorkFlowEntityFactory;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.control.workflow.NewWorkFlowFactory;
import org.allbinary.logic.control.workflow.WorkFlowData;
import org.allbinary.logic.control.workflow.WorkFlowInterface;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface;
import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class WorkFlowRequestHelper extends ModifyTable {
    public final logUtil : LogUtil;
    private final abeClientInformation : AbeClientInformationInterface;
    private var workFlowInterface : WorkFlowInterface;
    public function new(hashMap : HashMap<Dynamic, Dynamic>, pageContext : PageContext) {
        super();
        this.logUtil = LogUtil.getInstance();
        this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        this.workFlowInterface = NewWorkFlowFactory.getInstance().getInstanceFor(this.abeClientInformation, hashMap, pageContext);
    }

    // throws Exception
    public override function delete() : String {
        try {
            final stringUtil : StringUtil = StringUtil.getInstance();
            WorkFlowEntityFactory.getInstance().create2().delete(this.workFlowInterface.getName(), stringUtil.EMPTY_STRING);
            var success : String = "Successfully Removed the workflow with " + jre.lang.JavaField.text(WorkFlowData.getInstance().NAME) + "= " + this.workFlowInterface.getName() + " from ";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        } catch (e : haxe.Exception) {
            try {
                var error : String = "Failed to remove workflow with " + jre.lang.JavaField.text(WorkFlowData.getInstance().NAME) + "= " + this.workFlowInterface.getName() + " from ";
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
                }
                throw new jre.lang.JavaException(e);
            } catch (e2 : haxe.Exception) {
                var error : String = "Failed to get data from workflowinterface to set error string";
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e2);
                }
                return error;
            }
        }
    }

    public override function insert() : String {
        try {
            var success : String = "New User Successfully added to the Users Table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "add()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to add User";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return error;
        }
    }

    public override function update() : String {
        try {
            var success : String = "Updated WorkFlow Successfully";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS)) {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        } catch (e : haxe.Exception) {
            var error : String = "Failed to update WorkFlow";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
    }

}

