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
package org.allbinary.input.automation.module.generic.configuration.profile.actions;

import org.allbinary.input.automation.module.DefaultListModelHelper;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JList;
//import javax.swing.JPanel;
//import javax.swing.JScrollPane;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;
//import javax.swing.event.ListSelectionEvent;
//import javax.swing.event.ListSelectionListener;

@:allow(org.allbinary.input.automation.module.generic.configuration.profile.actions) class GenericProfileActionsJPanel extends JPanel {
    public final logUtil : LogUtil;
    private final commonStrings : CommonStrings;
    private var genericProfileActions : GenericProfileActions = null;
    private var genericProfileActionJPanel : GenericProfileActionJPanel = null;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.initComponents();
    }

    private function initComponents() : Void {
        this.newProfileActionJDialog = new JDialog();
        this.newProfileActionJLabel = new JLabel();
        this.okNewProfileActionJButton = new JButton();
        this.newProfileActionJTextField = new JTextField();
        this.genericProfileActionsJPanel = new JPanel();
        this.genericProfileActionsJScrollPane = new JScrollPane();
        this.genericProfileActionsJList = new JList();
        this.newActionJButton = new JButton();
        this.deleteActionJButton = new JButton();
        this.saveJButton = new JButton();
        this.blankGenericProfileActionJPanel = new JPanel();
        this.newProfileActionJDialog.setMinimumSize(new Dimension(250, 150));
        this.newProfileActionJDialog.setResizable(false);
        this.newProfileActionJLabel.setText("New Action Name");
        this.okNewProfileActionJButton.setText("Ok");
        this.okNewProfileActionJButton.addActionListener(new GPAJP_Anon_initComponents_1_0i8woo8(this));
        var newProfileActionJDialogLayout : GroupLayout = new GroupLayout(this.newProfileActionJDialog.getContentPane());
        this.newProfileActionJDialog.getContentPane().setLayout(newProfileActionJDialogLayout);
        newProfileActionJDialogLayout.setHorizontalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(93, 93, 93).addComponent(okNewProfileActionJButton)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(75, 75, 75).addComponent(newProfileActionJLabel)).addGroup(newProfileActionJDialogLayout.createSequentialGroup().addGap(29, 29, 29).addComponent(newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, 178, GroupLayout.PREFERRED_SIZE))).addContainerGap(34, Short.MAX_VALUE)));
        newProfileActionJDialogLayout.setVerticalGroup(newProfileActionJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(GroupLayout.Alignment.TRAILING, newProfileActionJDialogLayout.createSequentialGroup().addContainerGap().addComponent(newProfileActionJLabel).addGap(21, 21, 21).addComponent(newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 20, Short.MAX_VALUE).addComponent(okNewProfileActionJButton).addContainerGap()));
        this.genericProfileActionsJPanel.setPreferredSize(new Dimension(10000, 10000));
        this.genericProfileActionsJList.addListSelectionListener(new GPAJP_Anon_initComponents_2_1o5grpu(this));
        this.genericProfileActionsJScrollPane.setViewportView(this.genericProfileActionsJList);
        this.newActionJButton.setText("New");
        this.newActionJButton.addActionListener(new GPAJP_Anon_initComponents_3_1cs1was(this));
        this.deleteActionJButton.setText("Delete");
        this.deleteActionJButton.addActionListener(new GPAJP_Anon_initComponents_4_0ds1o4n(this));
        this.saveJButton.setText("Save");
        this.saveJButton.addActionListener(new GPAJP_Anon_initComponents_5_0jm02y9(this));
        this.blankGenericProfileActionJPanel.setMinimumSize(new Dimension(500, 300));
        var blankGenericProfileActionJPanelLayout : GroupLayout = new GroupLayout(this.blankGenericProfileActionJPanel);
        this.blankGenericProfileActionJPanel.setLayout(blankGenericProfileActionJPanelLayout);
        blankGenericProfileActionJPanelLayout.setHorizontalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 500, Short.MAX_VALUE));
        blankGenericProfileActionJPanelLayout.setVerticalGroup(blankGenericProfileActionJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 296, Short.MAX_VALUE));
        var genericProfileActionsJPanelLayout : GroupLayout = new GroupLayout(this.genericProfileActionsJPanel);
        this.genericProfileActionsJPanel.setLayout(genericProfileActionsJPanelLayout);
        genericProfileActionsJPanelLayout.setHorizontalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(genericProfileActionsJScrollPane, GroupLayout.PREFERRED_SIZE, 95, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(blankGenericProfileActionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addComponent(newActionJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(deleteActionJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(saveJButton).addContainerGap()));
        genericProfileActionsJPanelLayout.setVerticalGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfileActionsJPanelLayout.createSequentialGroup().addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(newActionJButton).addComponent(deleteActionJButton).addComponent(saveJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(genericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING, false).addComponent(blankGenericProfileActionJPanel, 0, 296, Short.MAX_VALUE).addComponent(genericProfileActionsJScrollPane, GroupLayout.DEFAULT_SIZE, 296, Short.MAX_VALUE)).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        var layout : GroupLayout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 596, GroupLayout.PREFERRED_SIZE).addContainerGap(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 336, GroupLayout.PREFERRED_SIZE));
    }

    public function setModel() : Void {
        var defaultListModelHelper : DefaultListModelHelper = this.getGenericProfileActions().getDefaultListModelHelper();
        if (defaultListModelHelper.getListModel().getSize() > 0) {
            this.genericProfileActionsJList.setModel(defaultListModelHelper.getListModel());
        }
    }

    private function saveJButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            this.getGenericProfileActions().save();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "saveJButtonActionPerformed", e);
        }
    }

    private function updateProfileActionUI(profileActionNameString : String) : Void {
        this.blankGenericProfileActionJPanel.removeAll();
        if (profileActionNameString != null) {
            var genericProfileAction : GenericProfileAction = this.getGenericProfileActions().getAction(profileActionNameString);
            this.setGenericProfileActionJPanel(new GenericProfileActionJPanel());
            this.getGenericProfileActionJPanel().setGenericProfileAction(genericProfileAction);
            this.getGenericProfileActionJPanel().updateProfileActionUI();
            var layout : GroupLayout = (cast this.blankGenericProfileActionJPanel.getLayout() : GroupLayout);
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE).addComponent(this.getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, Short.MAX_VALUE).addComponent(this.getGenericProfileActionJPanel(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
            this.logUtil.putF("Setting Configuration Profile Actions JPanel", this, "genericProfileActionsJListValueChanged");
        }
    }

    private function genericProfileActionsJListValueChanged(evt : ListSelectionEvent) : Void {
        try {
            var profileActionNameString : String = (cast this.genericProfileActionsJList.getSelectedValue() : String);
            this.updateProfileActionUI(profileActionNameString);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "genericProfileActionsJListValueChanged", e);
        }
    }

    private function okNewProfileActionJButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            var newActionName : String = this.newProfileActionJTextField.getText();
            this.getGenericProfileActions().add(newActionName);
            this.setModel();
            this.genericProfileActionsJList.setSelectedValue(newActionName, true);
            this.newProfileActionJDialog.setVisible(false);
            this.updateProfileActionUI(newActionName);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okNewProfileActionJButtonActionPerformed", e);
        }
    }

    private function deleteActionJButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            var anyType : haxe.ds.Vector<Any> = this.genericProfileActionsJList.getSelectedValues();
            for (index in 0...anyType.length) {
                var nextSelectedValueString : String = (cast anyType[index] : String);
                this.getGenericProfileActions().remove(nextSelectedValueString);
            }
            this.selectFirstElement();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteActionJButtonActionPerformed", e);
        }
    }

    // throws Exception
    public function selectFirstElement() : Void {
        this.setModel();
        if (this.genericProfileActionsJList.getModel().getSize() > 0) {
            this.genericProfileActionsJList.setSelectedValue(this.genericProfileActionsJList.getModel().getElementAt(0), true);
            this.updateProfileActionUI((cast this.genericProfileActionsJList.getModel().getElementAt(0) : String));
        } else {
            this.blankGenericProfileActionJPanel.removeAll();
            this.blankGenericProfileActionJPanel.repaint();
        }
    }

    public function getGenericProfileActionJPanel() : GenericProfileActionJPanel {
        return this.genericProfileActionJPanel;
    }

    public function setGenericProfileActionJPanel(genericProfileActionJPanel : GenericProfileActionJPanel) : Void {
        this.genericProfileActionJPanel = genericProfileActionJPanel;
    }

    public function getGenericProfileActions() : GenericProfileActions {
        return this.genericProfileActions;
    }

    public function setGenericProfileActions(genericProfileActions : GenericProfileActions) : Void {
        this.genericProfileActions = genericProfileActions;
    }

    private function newActionJButtonActionPerformed(evt : ActionEvent) : Void {
        this.newProfileActionJDialog.setVisible(true);
    }

    private var blankGenericProfileActionJPanel : JPanel = null;
    private var deleteActionJButton : JButton = null;
    private var genericProfileActionsJList : JList = null;
    private var genericProfileActionsJPanel : JPanel = null;
    private var genericProfileActionsJScrollPane : JScrollPane = null;
    private var newActionJButton : JButton = null;
    private var newProfileActionJDialog : JDialog = null;
    private var newProfileActionJLabel : JLabel = null;
    private var newProfileActionJTextField : JTextField = null;
    private var okNewProfileActionJButton : JButton = null;
    private var saveJButton : JButton = null;
}

