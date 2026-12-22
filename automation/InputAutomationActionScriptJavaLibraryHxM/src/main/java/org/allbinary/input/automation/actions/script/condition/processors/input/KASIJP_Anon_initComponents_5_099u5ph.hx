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
package org.allbinary.input.automation.actions.script.condition.processors.input;

//import javax.swing.DefaultComboBoxModel;
//import javax.swing.ComboBoxModel;
import org.allbinary.input.KeySingletonFactory;
import org.allbinary.input.automation.robot.InputRobot;
import org.allbinary.input.automation.robot.InputRobotFactory;
import org.allbinary.input.automation.robot.TempInputRobotNames;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.string.CommonPhoneStrings;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.Insets;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.BorderFactory;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JComboBox;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JRadioButton;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;
//import javax.swing.SwingConstants;

@:allow(org.allbinary.input.automation.actions.script.condition.processors.input) class KASIJP_Anon_initComponents_5_099u5ph implements ActionListener {
    public var jouter : KeyboardActionScriptInputJPanel;
    public function new(jouter : KeyboardActionScriptInputJPanel) {
        this.jouter = jouter;
    }

    public function actionPerformed(evt : ActionEvent) : Void {
        jouter.simultaneousJRadioButtonActionPerformed(evt);
    }

}

