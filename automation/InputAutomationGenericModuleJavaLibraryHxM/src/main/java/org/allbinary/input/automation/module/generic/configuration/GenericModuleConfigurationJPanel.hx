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
package org.allbinary.input.automation.module.generic.configuration;

import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile;
import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType;
import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles;
import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions;
import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import jre.awt.Dimension;
//import java.awt.GridLayout;
//import java.awt.Insets;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.BorderFactory;
//import javax.swing.ButtonGroup;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JCheckBox;
//import javax.swing.JDialog;
//import javax.swing.JLabel;
//import javax.swing.JList;
//import javax.swing.JPanel;
//import javax.swing.JRadioButton;
//import javax.swing.JScrollPane;
//import javax.swing.JTabbedPane;
//import javax.swing.JTextField;
//import javax.swing.LayoutStyle;
//import javax.swing.event.ListSelectionEvent;
//import javax.swing.event.ListSelectionListener;

@:allow(org.allbinary.input.automation.module.generic.configuration) class GenericModuleConfigurationJPanel extends JPanel implements GenericModuleConfigurationInterface {
    public final logUtil : LogUtil;
    private final stringUtil : StringUtil;
    private final commonStrings : CommonStrings;
    private var genericProfiles : GenericProfiles = null;
    private var selectedGenericProfile : GenericProfile = null;
    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
        this.stringUtil = StringUtil.getInstance();
        this.commonStrings = CommonStrings.getInstance();
        this.initComponents();
        this.setGenericProfiles(new GenericProfiles(GenericProfiles.DEFAULT_FILE));
        this.selectFirstElement();
    }

    private function initComponents() : Void {
        this.newProfileJDialog = new JDialog();
        this.okNewProfileJButton = new JButton();
        this.newProfileNameJLabel = new JLabel();
        this.newProfileNameJTextField = new JTextField();
        this.buttonGroup2 = new ButtonGroup();
        this.genericJTabbedPane = new JTabbedPane();
        this.genericProfilesJPanel = new JPanel();
        this.genericProfilesJScrollPane = new JScrollPane();
        this.genericProfilesJList = new JList();
        this.newProfileJButton = new JButton();
        this.deleteProfileJButton = new JButton();
        this.jPanel1 = new JPanel();
        this.screenCaptureJRadioButton = new JRadioButton();
        this.jLabel1 = new JLabel();
        this.jLabel2 = new JLabel();
        this.savedCaptureJRadioButton = new JRadioButton();
        this.captureMotionAnalysisJCheckBox = new JCheckBox();
        this.captureComparisonJCheckBox = new JCheckBox();
        this.jLabel3 = new JLabel();
        this.blankGenericProfileActionsJPanel = new JPanel();
        this.newProfileJDialog.setMinimumSize(new Dimension(250, 150));
        this.newProfileJDialog.setResizable(false);
        this.okNewProfileJButton.setText("Ok");
        this.okNewProfileJButton.addActionListener(new GMCJP_Anon_initComponents_1_07wfekb(this));
        this.newProfileNameJLabel.setText("New Profile Name");
        var newProfileJDialogLayout : GroupLayout = new GroupLayout(this.newProfileJDialog.getContentPane());
        this.newProfileJDialog.getContentPane().setLayout(newProfileJDialogLayout);
        newProfileJDialogLayout.setHorizontalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(80, 80, 80).addComponent(newProfileNameJLabel)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(30, 30, 30).addComponent(newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, 180, GroupLayout.PREFERRED_SIZE)).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(100, 100, 100).addComponent(okNewProfileJButton))).addContainerGap(35, Short.MAX_VALUE)));
        newProfileJDialogLayout.setVerticalGroup(newProfileJDialogLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(newProfileJDialogLayout.createSequentialGroup().addGap(10, 10, 10).addComponent(newProfileNameJLabel).addGap(16, 16, 16).addComponent(newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap(20, 20, 20).addComponent(okNewProfileJButton)));
        setLayout(new GridLayout(1, 0));
        setMinimumSize(new Dimension(400, 300));
        setPreferredSize(new Dimension(700, 700));
        this.genericJTabbedPane.setToolTipText(this.stringUtil.EMPTY_STRING);
        this.genericJTabbedPane.setMinimumSize(new Dimension(800, 600));
        this.genericProfilesJPanel.setMinimumSize(new Dimension(400, 300));
        this.genericProfilesJPanel.setPreferredSize(new Dimension(0, 0));
        this.genericProfilesJList.addListSelectionListener(new GMCJP_Anon_initComponents_2_110wdz5(this));
        this.genericProfilesJScrollPane.setViewportView(this.genericProfilesJList);
        this.newProfileJButton.setText("New");
        this.newProfileJButton.setToolTipText("Creates a new profile");
        this.newProfileJButton.addActionListener(new GMCJP_Anon_initComponents_3_1v9y82f(this));
        this.deleteProfileJButton.setText("Delete");
        this.deleteProfileJButton.setToolTipText("Deletes the selected profile");
        this.deleteProfileJButton.addActionListener(new GMCJP_Anon_initComponents_4_0tzjeno(this));
        this.jPanel1.setPreferredSize(new Dimension(1000, 100));
        this.screenCaptureJRadioButton.setText("Screen Captures");
        this.screenCaptureJRadioButton.setToolTipText("Records the screen into memory for logical processing");
        this.screenCaptureJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.screenCaptureJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.screenCaptureJRadioButton.addActionListener(new GMCJP_Anon_initComponents_5_07ihlya(this));
        this.jLabel1.setText("Profile Options");
        this.jLabel2.setText("Process From:");
        this.savedCaptureJRadioButton.setText("Saved Images");
        this.savedCaptureJRadioButton.setToolTipText("Loads images from files for logical processing.  Usually for debugging your profile actions");
        this.savedCaptureJRadioButton.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.savedCaptureJRadioButton.setMargin(new Insets(0, 0, 0, 0));
        this.savedCaptureJRadioButton.addActionListener(new GMCJP_Anon_initComponents_6_103nzko(this));
        this.captureMotionAnalysisJCheckBox.setText("Motion Analysis");
        this.captureMotionAnalysisJCheckBox.setToolTipText("Uses image comparison and contraints to locate moving objects");
        this.captureMotionAnalysisJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.captureMotionAnalysisJCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.captureMotionAnalysisJCheckBox.addActionListener(new GMCJP_Anon_initComponents_7_1w09c9a(this));
        this.captureComparisonJCheckBox.setText("Comparison");
        this.captureComparisonJCheckBox.setToolTipText("Compares the last two input images for multi image logic");
        this.captureComparisonJCheckBox.setBorder(BorderFactory.createEmptyBorder(0, 0, 0, 0));
        this.captureComparisonJCheckBox.setMargin(new Insets(0, 0, 0, 0));
        this.captureComparisonJCheckBox.addActionListener(new GMCJP_Anon_initComponents_8_0s7b00v(this));
        this.jLabel3.setText("Image Processing:");
        this.jLabel3.setToolTipText("Turns on/off various extended image processing");
        var jPanel1Layout : GroupLayout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(screenCaptureJRadioButton).addComponent(jLabel1).addComponent(jLabel2).addComponent(savedCaptureJRadioButton).addComponent(captureMotionAnalysisJCheckBox).addComponent(captureComparisonJCheckBox).addComponent(jLabel3)).addContainerGap(22, Short.MAX_VALUE)));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addComponent(jLabel1).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel2).addGap(7, 7, 7).addComponent(screenCaptureJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(savedCaptureJRadioButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jLabel3).addGap(7, 7, 7).addComponent(captureComparisonJCheckBox).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(captureMotionAnalysisJCheckBox).addContainerGap(106, Short.MAX_VALUE)));
        var genericProfilesJPanelLayout : GroupLayout = new GroupLayout(this.genericProfilesJPanel);
        this.genericProfilesJPanel.setLayout(genericProfilesJPanelLayout);
        genericProfilesJPanelLayout.setHorizontalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(newProfileJButton).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(deleteProfileJButton)).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addComponent(genericProfilesJScrollPane, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addComponent(jPanel1, GroupLayout.DEFAULT_SIZE, 119, Short.MAX_VALUE))).addContainerGap()));
        genericProfilesJPanelLayout.setVerticalGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(genericProfilesJPanelLayout.createSequentialGroup().addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(newProfileJButton).addComponent(deleteProfileJButton)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(genericProfilesJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(jPanel1, GroupLayout.DEFAULT_SIZE, 246, Short.MAX_VALUE).addComponent(genericProfilesJScrollPane, GroupLayout.DEFAULT_SIZE, 246, Short.MAX_VALUE))));
        this.genericJTabbedPane.addTab("Profiles", genericProfilesJPanel);
        var blankGenericProfileActionsJPanelLayout : GroupLayout = new GroupLayout(this.blankGenericProfileActionsJPanel);
        this.blankGenericProfileActionsJPanel.setLayout(blankGenericProfileActionsJPanelLayout);
        blankGenericProfileActionsJPanelLayout.setHorizontalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE));
        blankGenericProfileActionsJPanelLayout.setVerticalGroup(blankGenericProfileActionsJPanelLayout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 275, Short.MAX_VALUE));
        this.genericJTabbedPane.addTab("Actions", blankGenericProfileActionsJPanel);
        add(this.genericJTabbedPane);
    }

    private function savedCaptureJRadioButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            if (this.savedCaptureJRadioButton.isSelected()) {
                this.logUtil.putF("Selected", this, "savedCaptureJRadioButtonActionPerformed");
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SAVED_CAPTURE);
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.SCREEN_CAPTURE);
                this.screenCaptureJRadioButton.setSelected(false);
                this.getGenericProfiles().save();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "savedCaptureJRadioButtonActionPerformed", e);
        }
    }

    private function screenCaptureJRadioButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            if (this.screenCaptureJRadioButton.isSelected()) {
                this.logUtil.putF("Selected", this, "screenCaptureJRadioButtonActionPerformed");
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SCREEN_CAPTURE);
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.SAVED_CAPTURE);
                this.savedCaptureJRadioButton.setSelected(false);
                this.getGenericProfiles().save();
            }
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "screenCaptureJRadioButtonActionPerformed", e);
        }
    }

    private function captureMotionAnalysisJCheckBoxActionPerformed(evt : ActionEvent) : Void {
        try {
            if (this.captureMotionAnalysisJCheckBox.isSelected()) {
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.MOTION);
            } else {
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.MOTION);
            }
            this.getGenericProfiles().save();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", e);
        }
    }

    private function captureComparisonJCheckBoxActionPerformed(evt : ActionEvent) : Void {
        try {
            if (this.captureComparisonJCheckBox.isSelected()) {
                this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.COMPARISON);
            } else {
                this.getSelectedGenericProfile().remove(GenericProfileDataWorkerType.COMPARISON);
            }
            this.getGenericProfiles().save();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "captureComparisonJCheckBoxActionPerformed", e);
        }
    }

    // throws Exception
    private function updateProfileUI(profileNameString : String) : Void {
        this.getBlankGenericProfileActionsJPanel().removeAll();
        if (profileNameString != null) {
            var genericProfileActionsJPanel : GenericProfileActionsJPanel = new GenericProfileActionsJPanel();
            this.setSelectedGenericProfile(this.getGenericProfiles().get(profileNameString));
            this.getSelectedGenericProfile().setGenericProfileActions(new GenericProfileActions(genericProfileActionsJPanel, profileNameString));
            genericProfileActionsJPanel.setGenericProfileActions(this.getSelectedGenericProfile().getGenericProfileActions());
            genericProfileActionsJPanel.selectFirstElement();
            var layout : GroupLayout = (cast this.getBlankGenericProfileActionsJPanel().getLayout() : GroupLayout);
            layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 395, Short.MAX_VALUE).addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
            layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 256, Short.MAX_VALUE).addComponent(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE));
            this.updateProfileOptions();
            this.logUtil.putF("Setting Configuration Profile JPanel", this, "updateProfileUI");
        } else {
            this.logUtil.putF("Null Configuration Profile", this, "updateProfileUI");
        }
    }

    // throws Exception
    private function selectFirstElement() : Void {
        this.genericProfilesJList.setModel(this.getGenericProfiles().getDefaultListModelHelper().getListModel());
        if (this.genericProfilesJList.getModel().getSize() > 0) {
            this.genericProfilesJList.setSelectedValue(this.genericProfilesJList.getModel().getElementAt(0), true);
            this.updateProfileUI((cast this.genericProfilesJList.getModel().getElementAt(0) : String));
        }
    }

    // throws Exception
    private function updateProfileOptions() : Void {
        this.logUtil.putF(this.commonStrings.START, this, "updateProfileOptions");
        var genericProfile : GenericProfile = this.getSelectedGenericProfile();
        var vector : BasicArrayList = genericProfile.getGenericProfileDataWorkerTypeVector();
        this.screenCaptureJRadioButton.setSelected(false);
        this.savedCaptureJRadioButton.setSelected(false);
        this.captureComparisonJCheckBox.setSelected(false);
        this.captureMotionAnalysisJCheckBox.setSelected(false);
        final size : Int = vector.size();
        for (index in 0...size) {
            var genericProfileDataWorkerType : GenericProfileDataWorkerType = (cast vector.get(index) : GenericProfileDataWorkerType);
            this.logUtil.putF(genericProfile.getName() + " has GenericProfileDataWorkerType: " + Std.string(genericProfileDataWorkerType), this, "updateProfileOptions");
            if (genericProfileDataWorkerType == GenericProfileDataWorkerType.SCREEN_CAPTURE) {
                this.logUtil.putF("Screen Capture Selected", this, "updateProfileOptions");
                this.screenCaptureJRadioButton.setSelected(true);
            } else if (genericProfileDataWorkerType == GenericProfileDataWorkerType.SAVED_CAPTURE) {
                this.logUtil.putF("Saved Capture Selected", this, "updateProfileOptions");
                this.savedCaptureJRadioButton.setSelected(true);
            } else if (genericProfileDataWorkerType == GenericProfileDataWorkerType.COMPARISON) {
                this.logUtil.putF("Checking Comparison Box", this, "updateProfileOptions");
                this.captureComparisonJCheckBox.setSelected(true);
            } else if (genericProfileDataWorkerType == GenericProfileDataWorkerType.MOTION) {
                this.logUtil.putF("Checking Motion Box", this, "updateProfileOptions");
                this.captureMotionAnalysisJCheckBox.setSelected(true);
            }
        }
        if (!this.screenCaptureJRadioButton.isSelected() && !this.savedCaptureJRadioButton.isSelected()) {
            this.screenCaptureJRadioButton.setSelected(true);
            this.getSelectedGenericProfile().add(GenericProfileDataWorkerType.SCREEN_CAPTURE);
        }
        this.logUtil.putF(this.commonStrings.END, this, "updateProfileOptions");
    }

    public function getBlankGenericProfileActionsJPanel() : JPanel {
        return this.blankGenericProfileActionsJPanel;
    }

    public function setBlankGenericProfileActionsJPanel(blankGenericProfileActionsJPanel : JPanel) : Void {
        this.blankGenericProfileActionsJPanel = blankGenericProfileActionsJPanel;
    }

    private function getGenericProfiles() : GenericProfiles {
        return this.genericProfiles;
    }

    private function setGenericProfiles(genericProfiles : GenericProfiles) : Void {
        this.genericProfiles = genericProfiles;
    }

    public function getSelectedGenericProfile() : GenericProfile {
        return this.selectedGenericProfile;
    }

    public function setSelectedGenericProfile(selectedGenericProfile : GenericProfile) : Void {
        this.selectedGenericProfile = selectedGenericProfile;
    }

    private function genericProfilesJListValueChanged(evt : ListSelectionEvent) : Void {
        try {
            var profileNameString : String = (cast this.genericProfilesJList.getSelectedValue() : String);
            this.updateProfileUI(profileNameString);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "genericProfilesJListValueChanged", e);
        }
    }

    private function deleteProfileJButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            var anyType : haxe.ds.Vector<Any> = this.genericProfilesJList.getSelectedValues();
            for (index in 0...anyType.length) {
                var nextSelectedValueString : String = (cast anyType[index] : String);
                this.getGenericProfiles().remove(nextSelectedValueString);
            }
            this.selectFirstElement();
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "deleteProfileJButtonActionPerformed", e);
        }
    }

    private function okNewProfileJButtonActionPerformed(evt : ActionEvent) : Void {
        try {
            var newProfileName : String = this.newProfileNameJTextField.getText();
            this.getGenericProfiles().add(newProfileName);
            this.genericProfilesJList.setModel(this.getGenericProfiles().getDefaultListModelHelper().getListModel());
            this.genericProfilesJList.setSelectedValue(newProfileName, true);
            this.newProfileJDialog.setVisible(false);
            this.updateProfileUI(newProfileName);
        } catch (e : haxe.Exception) {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "okNewProfileJButtonActionPerformed", e);
        }
    }

    private function newProfileJButtonActionPerformed(evt : ActionEvent) : Void {
        this.newProfileJDialog.setVisible(true);
    }

    private var blankGenericProfileActionsJPanel : JPanel = null;
    private var buttonGroup2 : ButtonGroup = null;
    private var captureComparisonJCheckBox : JCheckBox = null;
    private var captureMotionAnalysisJCheckBox : JCheckBox = null;
    private var deleteProfileJButton : JButton = null;
    private var genericJTabbedPane : JTabbedPane = null;
    private var genericProfilesJList : JList = null;
    private var genericProfilesJPanel : JPanel = null;
    private var genericProfilesJScrollPane : JScrollPane = null;
    private var jLabel1 : JLabel = null;
    private var jLabel2 : JLabel = null;
    private var jLabel3 : JLabel = null;
    private var jPanel1 : JPanel = null;
    private var newProfileJButton : JButton = null;
    private var newProfileJDialog : JDialog = null;
    private var newProfileNameJLabel : JLabel = null;
    private var newProfileNameJTextField : JTextField = null;
    private var okNewProfileJButton : JButton = null;
    private var savedCaptureJRadioButton : JRadioButton = null;
    private var screenCaptureJRadioButton : JRadioButton = null;
}

