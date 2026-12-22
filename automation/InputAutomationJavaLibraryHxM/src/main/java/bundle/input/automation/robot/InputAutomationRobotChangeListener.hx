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
package bundle.input.automation.robot;

import org.allbinary.input.automation.robot.osgi.InputAutomationRobotChangeEvent;

interface InputAutomationRobotChangeListener {
    function onAdd(...args : Dynamic) : Dynamic;

    function onAdd_InputAutomationRobotChangeEvent(inputAutomationRobotChangeEvent : InputAutomationRobotChangeEvent) : Void;

    function onRemove(...args : Dynamic) : Dynamic;

    function onRemove_InputAutomationRobotChangeEvent(inputAutomationRobotChangeEvent : InputAutomationRobotChangeEvent) : Void;

}

