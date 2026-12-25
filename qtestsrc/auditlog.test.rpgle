**free

ctl-opt nomain;

/include 'ref/auditlog.rpgleinc'
/include qinclude,TESTCASE

dcl-proc test_initEnablesDefaults export;
  dcl-pi *n extproc(*dclcase) end-pi;

  dcl-ds actualConfig likeds(AUDIT_CONFIG_T) inz;

  nEqual(*on : AuditLog_Init(*ON));
  nEqual(*on : AuditLog_GetConfig(actualConfig));
  nEqual(*on : actualConfig.active);
  nEqual(*off : actualConfig.asyncMode);
  nEqual(*on : actualConfig.captureIP);
  nEqual(*on : actualConfig.captureJob);
  iEqual(2555 : actualConfig.maxRetentionDays);
  nEqual(*off : actualConfig.compressionEnabled);
end-proc;

dcl-proc test_setAndGetConfig export;
  dcl-pi *n extproc(*dclcase) end-pi;

  dcl-ds expectedConfig likeds(AUDIT_CONFIG_T) inz;
  dcl-ds actualConfig likeds(AUDIT_CONFIG_T) inz;

  expectedConfig.active = *off;
  expectedConfig.asyncMode = *on;
  expectedConfig.captureIP = *off;
  expectedConfig.captureJob = *off;
  expectedConfig.maxRetentionDays = 30;
  expectedConfig.compressionEnabled = *on;

  nEqual(*on : AuditLog_SetConfig(expectedConfig));
  nEqual(*on : AuditLog_GetConfig(actualConfig));
  nEqual(expectedConfig.active : actualConfig.active);
  nEqual(expectedConfig.asyncMode : actualConfig.asyncMode);
  nEqual(expectedConfig.captureIP : actualConfig.captureIP);
  nEqual(expectedConfig.captureJob : actualConfig.captureJob);
  iEqual(expectedConfig.maxRetentionDays : actualConfig.maxRetentionDays);
  nEqual(expectedConfig.compressionEnabled : actualConfig.compressionEnabled);
end-proc;
