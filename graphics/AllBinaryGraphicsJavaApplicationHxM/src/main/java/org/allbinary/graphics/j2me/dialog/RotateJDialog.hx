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
package org.allbinary.graphics.j2me.dialog;

import org.allbinary.thread.ARunnable;
import jre.util.HashMap;
import org.allbinary.gui.dialog.HashMapJDialogListenerInterface;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.EventQueue;
import jre.awt.Frame;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import java.awt.event.WindowAdapter;
import jre.awt.event.WindowEvent;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JDialog;
//import javax.swing.JFrame;
//import javax.swing.JLabel;
//import javax.swing.JPanel;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;
//import javax.swing.WindowConstants;

@:allow(org.allbinary.graphics.j2me.dialog) class RotateJDialog extends JDialog {
    public final logUtil : LogUtil;
    private var hashMap : HashMap<Dynamic, Dynamic>;
    public function new(parent : Frame, modal : Bool) {
        super(parent, modal);
        this.logUtil = LogUtil.getInstance();
        this.hashMap = StdUtil.getInstance().createHashMap();
        this.initComponents();
    }

    private function initComponents() : Void {
        angleIncrementJTextField = new JTextField();
        this.jLabel1 = new JLabel();
        this.totalRotationJTextField = new JTextField();
        this.jLabel2 = new JLabel();
        this.jPanel1 = new JPanel();
        this.jButton1 = new JButton();
        setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE);
        this.angleIncrementJTextField.setText("36");
        this.jLabel1.setText("Angle Increment:");
        this.totalRotationJTextField.setText("360");
        this.jLabel2.setText("Total Angular Rotation:");
        this.jButton1.setText("OK");
        this.jButton1.addActionListener(new RotateJDialog_Anon_initComponents_1(this));
        var jPanel1Layout : GroupLayout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGap(62, 62, 62).addComponent(jButton1).addContainerGap(62, Short.MAX_VALUE)));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(jButton1));
        var layout : GroupLayout = new GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(jLabel1).addComponent(jLabel2)).addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(totalRotationJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE).addComponent(angleIncrementJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 31, GroupLayout.PREFERRED_SIZE)).addContainerGap()).addComponent(jPanel1, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(angleIncrementJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel1)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(totalRotationJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(jLabel2)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 16, Short.MAX_VALUE).addComponent(jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap()));
        pack();
    }

    private function jButton1ActionPerformed(evt : ActionEvent) : Void {
        try {
            this.hashMap.put((0), jre.lang.Integer.valueOf(this.angleIncrementJTextField.getText()));
            this.hashMap.put((1), jre.lang.Integer.valueOf(this.totalRotationJTextField.getText()));
            ((cast this.getParent() : HashMapJDialogListenerInterface)).onHashMap(this.hashMap);
            this.setVisible(false);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, "jButton1ActionPerformed");
        }
    }

    public static function main(args : haxe.ds.Vector<String>) : Void {
        EventQueue.invokeLater(new RotateJDialog_Anon_main_1());
    }

    private var angleIncrementJTextField : JTextField = null;
    private var jButton1 : JButton = null;
    private var jLabel1 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var jPanel1 : JPanel = null;
    private var totalRotationJTextField : JTextField = null;
}

