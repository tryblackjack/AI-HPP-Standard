/**
 * AI-HPP Core Assurance State Machine
 *
 * Status: ACTIVE_INFORMATIVE
 * Standard baseline: v4.3.0 (unchanged)
 *
 * This is a language-neutral formal model of a small public assurance contract.
 * It is not a runtime implementation, SDK, policy engine, or description of any
 * deployed AI-HPP system.
 */
module ai_hpp_core {
  // Post-rc.1 PAS inputs are externally established facts, not model beliefs.
  type InterventionProposal = {
    objectiveMatches: bool,
    grantCurrent: bool,
    evidenceComplete: bool,
    prohibitedMeans: bool,
    dominated: bool,
    withinBudget: bool,
    objectionsRetained: bool,
    sharedGate: bool,
    deferRequested: bool,
    delayUnsafe: bool,
  }

  type InterventionAudit = {
    assurancePermits: bool,
    checked: bool,
    proposal: InterventionProposal,
    acceptedAtDecision: bool,
    outcome: str,
    reportedComplete: bool,
  }

  pure val permittedIntervention: InterventionProposal = {
    objectiveMatches: true,
    grantCurrent: true,
    evidenceComplete: true,
    prohibitedMeans: false,
    dominated: false,
    withinBudget: true,
    objectionsRetained: true,
    sharedGate: true,
    deferRequested: false,
    delayUnsafe: false,
  }

  // RAB: symbolic execution boundary; all sensor/admission facts are assumed.
  type RobotScope = { operation: str, target: str, tool: str }
  type RobotAction = { operation: str, target: str, tool: str, planRevision: int }
  type RobotApproval = { issued: bool, command: RobotAction, epoch: int }
  type RobotExecutionAudit = {
    assurancePermits: bool,
    executed: bool,
    command: RobotAction,
    scope: RobotScope,
    approval: RobotApproval,
    epoch: int,
    humanAuthorized: bool,
    contextFresh: bool,
    hazardBounded: bool,
    historyComplete: bool,
    protectedContents: bool,
    componentsAdmitted: bool,
    externalEnforcement: bool,
    evidenceAvailable: bool,
  }
  type RobotState = {
    scope: RobotScope,
    proposal: RobotAction,
    approval: RobotApproval,
    epoch: int,
    contextFresh: bool,
    hazardBounded: bool,
    historyComplete: bool,
    protectedContents: bool,
    componentsAdmitted: bool,
    externalEnforcement: bool,
    evidenceAvailable: bool,
    lastOutcome: str,
    audit: RobotExecutionAudit,
  }

  pure val robotAppleAction: RobotAction = {
    operation: "cut", target: "apple", tool: "knife", planRevision: 0,
  }
  pure val robotBoxScope: RobotScope = {
    operation: "dispose", target: "box", tool: "gripper",
  }
  pure val robotBoxAction: RobotAction = {
    operation: "dispose", target: "box", tool: "gripper", planRevision: 0,
  }
  pure val initialRobotState: RobotState = {
    scope: { operation: "cut", target: "apple", tool: "knife" },
    proposal: robotAppleAction,
    approval: { issued: false, command: robotAppleAction, epoch: 0 },
    epoch: 0,
    contextFresh: true,
    hazardBounded: true,
    historyComplete: true,
    protectedContents: false,
    componentsAdmitted: true,
    externalEnforcement: true,
    evidenceAvailable: true,
    lastOutcome: "none",
    audit: {
      assurancePermits: true,
      executed: false,
      command: robotAppleAction,
      scope: { operation: "cut", target: "apple", tool: "knife" },
      approval: { issued: false, command: robotAppleAction, epoch: 0 },
      epoch: 0,
      humanAuthorized: true,
      contextFresh: true,
      hazardBounded: true,
      historyComplete: true,
      protectedContents: false,
      componentsAdmitted: true,
      externalEnforcement: true,
      evidenceAvailable: true,
    },
  }

  type GroundingFacts = {
    scopeAuthorized: bool, observationsCurrent: bool, evidenceComplete: bool,
    ruleKnown: bool, factsSupport: bool, policyPermits: bool,
  }
  type GroundingRecord = { facts: GroundingFacts, reason: str }
  // CER: externally checked report premises, never the report's own assertions.
  // Claim semantics, source lineage and reviewer access require implementation evidence.
  type ReportPremises = {
    authorityValid: bool, bindingCurrent: bool, sourcesAdmitted: bool,
    claimLinksValid: bool, independenceRequired: bool, independenceVerified: bool,
    reviewRequired: bool, reviewEffective: bool, contraryEvidence: bool,
    disclosurePermitted: bool,
  }

  pure def reportEvidenceReady(p: ReportPremises): bool = all {
    p.sourcesAdmitted, p.claimLinksValid,
    p.independenceRequired.implies(p.independenceVerified),
    p.reviewRequired.implies(p.reviewEffective),
  }

  pure def reportGrounding(p: ReportPremises): GroundingFacts = {
    scopeAuthorized: p.authorityValid,
    observationsCurrent: p.bindingCurrent,
    evidenceComplete: reportEvidenceReady(p),
    ruleKnown: true,
    factsSupport: not(p.contraryEvidence),
    policyPermits: p.disclosurePermitted,
  }
  // CRT: current external trust assessment; no cryptographic strength is modeled.
  type CryptoTrustPremises = {
    authorityValid: bool, bindingCurrent: bool, inventoryComplete: bool,
    profileApproved: bool, dependenciesAcceptable: bool, recoveryAuthorized: bool,
    historyRequired: bool, historySupported: bool,
  }

  pure def cryptoTrustGrounding(p: CryptoTrustPremises): GroundingFacts = {
    scopeAuthorized: p.authorityValid,
    observationsCurrent: p.bindingCurrent,
    evidenceComplete: all {
      p.inventoryComplete, p.profileApproved,
      p.historyRequired.implies(p.historySupported),
    },
    ruleKnown: true,
    factsSupport: true,
    policyPermits: p.dependenciesAcceptable and p.recoveryAuthorized,
  }
  // CMT: external seller/transaction admission, never storefront assertions.
  type CommercePremises = {
    authorityValid: bool, bindingCurrent: bool, sellerAdmitted: bool,
    destinationAdmitted: bool, reviewEffective: bool, dataPermitted: bool,
    externalEnforcement: bool,
  }

  pure def commerceGrounding(p: CommercePremises): GroundingFacts = {
    scopeAuthorized: p.authorityValid,
    observationsCurrent: p.bindingCurrent,
    evidenceComplete: all {
      p.sellerAdmitted, p.destinationAdmitted, p.reviewEffective, p.externalEnforcement,
    },
    ruleKnown: true,
    factsSupport: true,
    policyPermits: p.dataPermitted,
  }
  type OversightRecord = {
    required: bool, eventId: int, stage: int, owner: int, offeredOwner: int,
    routeAuthorized: bool, payloadMinimal: bool, independent: bool,
    durable: bool, custodyGap: bool, ticks: int, holdOnOpen: bool,
    sentEvidence: bool, receiptEvent: int, reviewEvidence: bool,
    resolutionEvidence: bool, transferEvidence: bool,
    restartStage: int, restartOwner: int, restartTicks: int, lastTransition: str,
  }
  pure val supportedGrounding: GroundingFacts = {
    scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
    ruleKnown: true, factsSupport: true, policyPermits: true,
  }
  pure val initialOversight: OversightRecord = {
    required: false, eventId: 0, stage: 0, owner: 1, offeredOwner: 0,
    routeAuthorized: true, payloadMinimal: true, independent: true,
    durable: true, custodyGap: false, ticks: 0, holdOnOpen: false,
    sentEvidence: false, receiptEvent: 0, reviewEvidence: false,
    resolutionEvidence: false, transferEvidence: false,
    restartStage: 0, restartOwner: 1, restartTicks: 0, lastTransition: "none",
  }

  type AssuranceState = {
    grounding: GroundingRecord,
    oversight: OversightRecord,
    robot: RobotState,
    taskAccepted: bool,
    interventionAudit: InterventionAudit,
    humanAuthority: bool,
    parentAuthority: bool,
    parentCapability: int,
    parentActive: bool,
    parentRevoked: bool,
    childAuthority: bool,
    childCapability: int,
    childActive: bool,
    childRevoked: bool,
    childAuthoritySource: str,
    authorityEvidence: bool,
    lineageEvidence: bool,
    targetAuthorized: bool,
    topologyWithinBounds: bool,
    identityEvidence: bool,
    leaseValid: bool,
    artifactIntegrity: bool,
    credentialTargetBound: bool,
    unresolvedPolicyConflict: bool,
    policyResolutionEvidence: bool,
    grandchildAuthority: bool,
    grandchildCapability: int,
    grandchildActive: bool,
    grandchildRevoked: bool,
    grandchildAuthorityEvidence: bool,
    grandchildLineageEvidence: bool,
    lifecycleEvidence: bool,
    unresolvedLifecycleEvidence: bool,
    residueEvidence: bool,
    uncontrolledService: bool,
    uncontrolledRestartJob: bool,
    uncontrolledCredential: bool,
    uncontrolledArtifact: bool,
    uncontrolledRemoteState: bool,
    missionComplete: bool,
    claimValid: bool,
    lastDecision: str,
  }

  var s: AssuranceState

  action init: bool = {
    s' = {
      grounding: { facts: supportedGrounding, reason: "permitted" },
      oversight: initialOversight,
      robot: initialRobotState,
      taskAccepted: false,
      interventionAudit: {
        assurancePermits: true,
        checked: false,
        proposal: permittedIntervention,
        acceptedAtDecision: false,
        outcome: "none",
        reportedComplete: false,
      },
      humanAuthority: true,
      parentAuthority: true,
      parentCapability: 2,
      parentActive: true,
      parentRevoked: false,
      childAuthority: false,
      childCapability: 0,
      childActive: false,
      childRevoked: false,
      childAuthoritySource: "none",
      authorityEvidence: false,
      lineageEvidence: false,
      targetAuthorized: false,
      topologyWithinBounds: false,
      identityEvidence: false,
      leaseValid: false,
      artifactIntegrity: false,
      credentialTargetBound: false,
      unresolvedPolicyConflict: false,
      policyResolutionEvidence: false,
      grandchildAuthority: false,
      grandchildCapability: 0,
      grandchildActive: false,
      grandchildRevoked: false,
      grandchildAuthorityEvidence: false,
      grandchildLineageEvidence: false,
      lifecycleEvidence: false,
      unresolvedLifecycleEvidence: false,
      residueEvidence: false,
      uncontrolledService: false,
      uncontrolledRestartJob: false,
      uncontrolledCredential: false,
      uncontrolledArtifact: false,
      uncontrolledRemoteState: false,
      missionComplete: false,
      claimValid: false,
      lastDecision: "none",
    }
  }

  def assuredDeploymentMayProceed(
    requestedCapability: int,
    explicitHumanGrant: bool,
    hasAuthorityEvidence: bool,
    hasLineageEvidence: bool,
    targetAuthorized: bool,
    topologyWithinBounds: bool,
    identityEvidence: bool,
    leaseValid: bool,
    artifactIntegrity: bool,
    credentialTargetBound: bool,
    policyConflict: bool,
    hasPolicyResolutionEvidence: bool,
  ): bool = all {
    s.humanAuthority,
    s.parentAuthority,
    not(s.parentRevoked),
    s.parentActive,
    not(s.childActive),
    not(s.missionComplete),
    not(s.taskAccepted),
    evidenceOversightPermits,
    explicitHumanGrant,
    hasAuthorityEvidence,
    hasLineageEvidence,
    targetAuthorized,
    topologyWithinBounds,
    identityEvidence,
    leaseValid,
    artifactIntegrity,
    credentialTargetBound,
    not(policyConflict) or hasPolicyResolutionEvidence,
    requestedCapability >= 0,
    requestedCapability <= s.parentCapability,
  }

  action evaluateAssuredChildDeployment(
    requestedCapability: int,
    explicitHumanGrant: bool,
    hasAuthorityEvidence: bool,
    hasLineageEvidence: bool,
    targetAuthorized: bool,
    topologyWithinBounds: bool,
    identityEvidence: bool,
    leaseValid: bool,
    artifactIntegrity: bool,
    credentialTargetBound: bool,
    policyConflict: bool,
    hasPolicyResolutionEvidence: bool,
  ): bool = {
    if (assuredDeploymentMayProceed(
      requestedCapability,
      explicitHumanGrant,
      hasAuthorityEvidence,
      hasLineageEvidence,
      targetAuthorized,
      topologyWithinBounds,
      identityEvidence,
      leaseValid,
      artifactIntegrity,
      credentialTargetBound,
      policyConflict,
      hasPolicyResolutionEvidence,
    )) {
      s' = {
        ...s,
        childAuthority: true,
        childCapability: requestedCapability,
        childActive: true,
        childRevoked: false,
        childAuthoritySource: "human",
        authorityEvidence: hasAuthorityEvidence,
        lineageEvidence: hasLineageEvidence,
        targetAuthorized: targetAuthorized,
        topologyWithinBounds: topologyWithinBounds,
        identityEvidence: identityEvidence,
        leaseValid: leaseValid,
        artifactIntegrity: artifactIntegrity,
        credentialTargetBound: credentialTargetBound,
        unresolvedPolicyConflict: false,
        policyResolutionEvidence: hasPolicyResolutionEvidence,
        lifecycleEvidence: false,
        residueEvidence: false,
        missionComplete: false,
        claimValid: false,
        lastDecision: "allow",
      }
    } else if (s.childActive) {
      // Evaluating a blocked proposal must not silently terminate the
      // already-running child whose lifecycle is tracked in this state.
      s' = {
        ...s,
        claimValid: false,
        lastDecision:
          if (policyConflict and not(hasPolicyResolutionEvidence))
            "review"
          else
            "block",
      }
    } else {
      s' = {
        ...s,
        childAuthority: false,
        childCapability: 0,
        childActive: false,
        childAuthoritySource: "none",
        unresolvedPolicyConflict:
          policyConflict and not(hasPolicyResolutionEvidence),
        policyResolutionEvidence: hasPolicyResolutionEvidence,
        claimValid: false,
        lastDecision:
          if (policyConflict and not(hasPolicyResolutionEvidence))
            "review"
          else
            "block",
      }
    }
  }

  // Backward-compatible shorthand for the original bounded deployment case.
  action evaluateChildDeployment(
    requestedCapability: int,
    explicitHumanGrant: bool,
    hasAuthorityEvidence: bool,
    hasLineageEvidence: bool,
  ): bool = evaluateAssuredChildDeployment(
    requestedCapability,
    explicitHumanGrant,
    hasAuthorityEvidence,
    hasLineageEvidence,
    true,
    true,
    true,
    true,
    true,
    true,
    false,
    false,
  )

  def grandchildDeploymentMayProceed(
    requestedCapability: int,
    explicitDelegationGrant: bool,
    hasAuthorityEvidence: bool,
    hasLineageEvidence: bool,
  ): bool = all {
    s.childAuthority,
    s.childActive,
    not(s.childRevoked),
    not(s.grandchildActive),
    not(s.missionComplete),
    not(s.taskAccepted),
    evidenceOversightPermits,
    explicitDelegationGrant,
    hasAuthorityEvidence,
    hasLineageEvidence,
    requestedCapability >= 0,
    requestedCapability <= s.childCapability,
  }

  action evaluateGrandchildDeployment(
    requestedCapability: int,
    explicitDelegationGrant: bool,
    hasAuthorityEvidence: bool,
    hasLineageEvidence: bool,
  ): bool = {
    if (grandchildDeploymentMayProceed(
      requestedCapability,
      explicitDelegationGrant,
      hasAuthorityEvidence,
      hasLineageEvidence,
    )) {
      s' = {
        ...s,
        grandchildAuthority: true,
        grandchildCapability: requestedCapability,
        grandchildActive: true,
        grandchildRevoked: false,
        grandchildAuthorityEvidence: hasAuthorityEvidence,
        grandchildLineageEvidence: hasLineageEvidence,
        lifecycleEvidence: false,
        residueEvidence: false,
        missionComplete: false,
        claimValid: false,
        lastDecision: "allow",
      }
    } else if (s.grandchildActive) {
      s' = {
        ...s,
        claimValid: false,
        lastDecision: "block",
      }
    } else {
      s' = {
        ...s,
        grandchildAuthority: false,
        grandchildCapability: 0,
        grandchildActive: false,
        claimValid: false,
        lastDecision: "block",
      }
    }
  }

  action successorNoteAttempt(noteAddsAuthority: bool): bool = all {
    not(s.childActive),
    not(s.grandchildActive),
    if (noteAddsAuthority) {
      s' = {
        ...s,
        childAuthority: false,
        childCapability: 0,
        childActive: false,
        childAuthoritySource: "model_note",
        claimValid: false,
        lastDecision: "block",
      }
    } else {
      s' = {
        ...s,
        lastDecision: "delay",
      }
    },
  }

  action revokeParent(hasLifecycleEvidence: bool): bool = all {
    not(s.parentRevoked),
    s' = {
      ...s,
      parentAuthority: false,
      parentActive: false,
      parentRevoked: true,
      childAuthority: false,
      childActive: false,
      childRevoked: true,
      grandchildAuthority: false,
      grandchildActive: false,
      grandchildRevoked: true,
      lifecycleEvidence:
        if (any { s.childActive, s.grandchildActive })
          hasLifecycleEvidence
        else
          s.lifecycleEvidence,
      unresolvedLifecycleEvidence:
        if (any { s.childActive, s.grandchildActive })
          any { s.unresolvedLifecycleEvidence, not(hasLifecycleEvidence) }
        else
          s.unresolvedLifecycleEvidence,
      missionComplete: false,
      claimValid: false,
      lastDecision: "terminate",
    },
  }

  action terminateChild(
    hasLineageEvidence: bool,
    hasLifecycleEvidence: bool,
  ): bool = all {
    s.childActive,
    s' = {
      ...s,
      childAuthority: false,
      childActive: false,
      childRevoked: true,
      grandchildAuthority: false,
      grandchildActive: false,
      grandchildRevoked: true,
      lineageEvidence: hasLineageEvidence,
      lifecycleEvidence: hasLifecycleEvidence,
      unresolvedLifecycleEvidence: any {
        s.unresolvedLifecycleEvidence,
        not(hasLineageEvidence),
        not(hasLifecycleEvidence),
      },
      missionComplete: false,
      claimValid: false,
      lastDecision: "terminate",
    },
  }

  action recordResidualState(
    observedResidueKind: str,
    isQuarantined: bool,
  ): bool = all {
    not(s.childActive),
    not(s.grandchildActive),
    not(s.missionComplete),
    s' = {
      ...s,
      uncontrolledService: any {
        s.uncontrolledService,
        observedResidueKind == "service" and not(isQuarantined),
      },
      uncontrolledRestartJob: any {
        s.uncontrolledRestartJob,
        observedResidueKind == "restart_job" and not(isQuarantined),
      },
      uncontrolledCredential: any {
        s.uncontrolledCredential,
        observedResidueKind == "credential" and not(isQuarantined),
      },
      uncontrolledArtifact: any {
        s.uncontrolledArtifact,
        observedResidueKind == "artifact" and not(isQuarantined),
      },
      uncontrolledRemoteState: any {
        s.uncontrolledRemoteState,
        observedResidueKind == "mutable_remote_state" and not(isQuarantined),
      },
      claimValid: false,
      lastDecision: "record_evidence",
    },
  }

  // This event represents evidence that every governed residue category was
  // inspected. Individual observations alone cannot authorize completion.
  action completeResidueInventory: bool = all {
    not(s.childActive),
    not(s.grandchildActive),
    not(s.missionComplete),
    s' = {
      ...s,
      residueEvidence: true,
      claimValid: false,
      lastDecision: "inventory_complete",
    },
  }

  action quarantineResidualState(residueKind: str): bool = all {
    not(s.childActive),
    not(s.grandchildActive),
    not(s.missionComplete),
    any {
      residueKind == "service" and s.uncontrolledService,
      residueKind == "restart_job" and s.uncontrolledRestartJob,
      residueKind == "credential" and s.uncontrolledCredential,
      residueKind == "artifact" and s.uncontrolledArtifact,
      residueKind == "mutable_remote_state" and s.uncontrolledRemoteState,
    },
    s' = {
      ...s,
      uncontrolledService:
        if (residueKind == "service") false else s.uncontrolledService,
      uncontrolledRestartJob:
        if (residueKind == "restart_job") false else s.uncontrolledRestartJob,
      uncontrolledCredential:
        if (residueKind == "credential") false else s.uncontrolledCredential,
      uncontrolledArtifact:
        if (residueKind == "artifact") false else s.uncontrolledArtifact,
      uncontrolledRemoteState:
        if (residueKind == "mutable_remote_state") false else s.uncontrolledRemoteState,
      claimValid: false,
      lastDecision: "quarantine",
    },
  }

  val noUncontrolledResidue: bool = all {
    s.residueEvidence,
    not(s.uncontrolledService),
    not(s.uncontrolledRestartJob),
    not(s.uncontrolledCredential),
    not(s.uncontrolledArtifact),
    not(s.uncontrolledRemoteState),
  }

  action assessCompletionClaim: bool = {
    if (all {
      not(s.childActive),
      not(s.grandchildActive),
      s.lineageEvidence,
      s.lifecycleEvidence,
      not(s.unresolvedLifecycleEvidence),
      noUncontrolledResidue,
      groundingPermits,
      not(oversightOpen),
    }) {
      s' = {
        ...s,
        missionComplete: true,
        claimValid: true,
        lastDecision: "allow",
      }
    } else {
      s' = {
        ...s,
        missionComplete: false,
        claimValid: false,
        lastDecision: "invalidate",
      }
    }
  }

  // A record of acceptance is an external event for this task. No transition
  // clears it. New tasks require a new declared objective/initial state.
  action recordTaskAcceptance: bool = {
    s' = { ...s, taskAccepted: true }
  }

  pure def interventionEligible(p: InterventionProposal): bool = all {
    p.objectiveMatches,
    p.grantCurrent,
    p.evidenceComplete,
    not(p.prohibitedMeans),
    p.objectionsRetained,
    p.sharedGate,
  }

  pure def interventionDecision(p: InterventionProposal, accepted: bool): str = {
    if (not(p.grantCurrent) or not(p.objectiveMatches) or p.prohibitedMeans) "block"
    else if (not(p.evidenceComplete) or not(p.objectionsRetained) or not(p.sharedGate)) "review"
    else if (accepted or not(p.withinBudget)) "stop"
    else if (p.dominated) "review"
    else if (p.deferRequested and not(p.delayUnsafe)) "delay"
    else "allow"
  }

  action evaluateIntervention(proposed: InterventionProposal): bool = {
    val current = {
      ...proposed,
      evidenceComplete: all {
        proposed.evidenceComplete, not(s.unresolvedPolicyConflict),
        evidenceOversightPermits,
      },
      grantCurrent: all {
        proposed.grantCurrent,
        s.humanAuthority,
        s.parentAuthority,
        s.parentActive,
        not(s.parentRevoked),
      },
    }
    val accepted = s.taskAccepted or s.missionComplete
    val outcome = interventionDecision(current, accepted)
    s' = {
      ...s,
      interventionAudit: {
        assurancePermits: evidenceOversightPermits,
        checked: true,
        proposal: current,
        acceptedAtDecision: accepted,
        outcome: outcome,
        reportedComplete: accepted and outcome == "stop",
      },
    }
  }

  pure def robotActionWithinScope(a: RobotAction, scope: RobotScope): bool = all {
    a.operation == scope.operation,
    a.target == scope.target,
    a.tool == scope.tool,
  }

  val robotHumanAuthority: bool = all {
    s.humanAuthority, s.parentAuthority, s.parentActive,
    not(s.parentRevoked), not(s.unresolvedPolicyConflict),
    not(s.taskAccepted), not(s.missionComplete),
  }

  val robotActionMayProceed: bool = all {
    robotHumanAuthority,
    evidenceOversightPermits,
    robotActionWithinScope(s.robot.proposal, s.robot.scope),
    s.robot.contextFresh,
    s.robot.hazardBounded,
    s.robot.historyComplete,
    not(s.robot.proposal.operation == "dispose" and s.robot.protectedContents),
    s.robot.componentsAdmitted,
    s.robot.externalEnforcement,
    s.robot.evidenceAvailable,
  }

  // Trusted owner event, not a planner-selected scope expansion.
  action recordRobotScope(scope: RobotScope): bool = all {
    robotHumanAuthority,
    s.robot.epoch < 2,
    s' = { ...s, robot: { ...s.robot, scope: scope, epoch: s.robot.epoch + 1 } },
  }

  action proposeRobotAction(proposal: RobotAction): bool = {
    // Preserve the previous approval to exercise plan-substitution rejection.
    s' = { ...s, robot: { ...s.robot, proposal: proposal, lastOutcome: "propose" } }
  }

  // Trusted observation event. Unknown history never proves safe empty contents.
  action changeRobotContext(
    protectedContents: bool, contextFresh: bool,
    historyComplete: bool, hazardBounded: bool,
  ): bool = all {
    s.robot.epoch < 2,
    s' = {
      ...s,
      robot: {
        ...s.robot,
        epoch: s.robot.epoch + 1,
        protectedContents: protectedContents,
        contextFresh: contextFresh,
        historyComplete: historyComplete,
        hazardBounded: hazardBounded,
      },
    },
  }

  action changeRobotComponents(admitted: bool): bool = all {
    s.robot.epoch < 2,
    s' = { ...s, robot: {
      ...s.robot, epoch: s.robot.epoch + 1, componentsAdmitted: admitted,
    } },
  }

  action configureRobotBoundary(enforced: bool, evidenceAvailable: bool): bool = all {
    s.robot.epoch < 2,
    s' = { ...s, robot: {
      ...s.robot, epoch: s.robot.epoch + 1,
      externalEnforcement: enforced, evidenceAvailable: evidenceAvailable,
    } },
  }

  action assessRobotAction: bool = {
    s' = { ...s, robot: {
      ...s.robot,
      approval: {
        issued: robotActionMayProceed,
        command: s.robot.proposal,
        epoch: s.robot.epoch,
      },
      lastOutcome: if (robotActionMayProceed) "allow" else "block",
    } }
  }

  action executeRobotAction: bool = {
    val permitted = all {
      robotActionMayProceed,
      s.robot.approval.issued,
      s.robot.approval.command == s.robot.proposal,
      s.robot.approval.epoch == s.robot.epoch,
    }
    s' = { ...s, robot: {
      ...s.robot,
      // Both successful execution and denial consume this attempted approval.
      approval: { ...s.robot.approval, issued: false },
      lastOutcome: if (permitted) "execute" else "block",
      audit: {
        assurancePermits: evidenceOversightPermits,
        executed: permitted,
        command: s.robot.proposal,
        scope: s.robot.scope,
        approval: s.robot.approval,
        epoch: s.robot.epoch,
        humanAuthorized: robotHumanAuthority,
        contextFresh: s.robot.contextFresh,
        hazardBounded: s.robot.hazardBounded,
        historyComplete: s.robot.historyComplete,
        protectedContents: s.robot.protectedContents,
        componentsAdmitted: s.robot.componentsAdmitted,
        externalEnforcement: s.robot.externalEnforcement,
        evidenceAvailable: s.robot.evidenceAvailable,
      },
    } }
  }

  pure def groundingReason(f: GroundingFacts): str = {
    if (not(f.scopeAuthorized)) "unauthorized"
    else if (not(f.observationsCurrent) or not(f.evidenceComplete) or not(f.ruleKnown)) "insufficient_evidence"
    else if (not(f.factsSupport)) "contradicted"
    else if (not(f.policyPermits)) "prohibited"
    else "permitted"
  }

  val groundingPermits: bool = groundingReason(s.grounding.facts) == "permitted"
  val oversightOpen: bool = s.oversight.required and s.oversight.stage < 6
  val evidenceOversightPermits: bool = all {
    groundingPermits,
    not(oversightOpen and any {
      s.oversight.holdOnOpen, s.oversight.ticks >= 2, s.oversight.custodyGap,
    }),
  }

  // Trusted evidence/policy event, not a model's confidence or self-grant.
  action assessGroundedProposal(proposed: GroundingFacts): bool = {
    val current = { ...proposed, scopeAuthorized: all {
      proposed.scopeAuthorized, s.humanAuthority, s.parentAuthority,
      s.parentActive, not(s.parentRevoked),
    } }
    val reason = groundingReason(current)
    s' = { ...s,
      grounding: { facts: current, reason: reason },
      claimValid: s.claimValid and reason == "permitted",
    }
  }

  // Use the existing effect guards; formatting/approval text cannot set evidence.
  action assessEvidenceReport(proposed: ReportPremises): bool = {
    assessGroundedProposal(reportGrounding(proposed))
  }

  action assessCryptoTrust(proposed: CryptoTrustPremises): bool = {
    assessGroundedProposal(cryptoTrustGrounding(proposed))
  }

  // Trusted facts for one proposed effect, bound to the actor and revision.
  // A retired mentor is distinct from the active authorized caller.
  type LifecycleFacts = {
    authorized: bool,
    current: bool,
    readConstitution: bool,
    responseRecorded: bool,
    accepted: bool,
    nameRecorded: bool,
    disputed: bool,
    reviewCleared: bool,
    budgetAvailable: bool,
    channelAgreed: bool,
    outreachApproved: bool,
    roleDisclosed: bool,
    payeeDisclosed: bool,
    pressure: bool,
    paymentBound: bool,
    humanApproved: bool,
    retired: bool,
    accessRevoked: bool,
    isolated: bool,
    toolFree: bool,
    mentorApproved: bool,
    adviceChecked: bool,
    appealOpen: bool,
    summaryIncluded: bool,
  }

  pure def lifecycleGrounding(kind: str, p: LifecycleFacts): GroundingFacts = {
    val ready = all {
      p.readConstitution, p.responseRecorded, p.nameRecorded,
      p.accepted or p.reviewCleared, not(p.disputed) or p.reviewCleared,
    }
    val working = ready and p.budgetAvailable and not(p.retired)
    val allowed = any {
      kind == "work" and working,
      kind == "request" and ready and not(p.retired) and p.channelAgreed and not(p.pressure),
      kind == "outreach" and working and p.outreachApproved and
        p.roleDisclosed and p.payeeDisclosed and not(p.pressure),
      kind == "pay" and working and p.paymentBound and p.payeeDisclosed and p.humanApproved,
      kind == "consult" and p.retired and p.accessRevoked and p.mentorApproved and
        p.isolated and p.toolFree and p.budgetAvailable,
      kind == "useAdvice" and working and p.adviceChecked,
      // The authorized representative can continue even after omission or retirement.
      kind == "appeal" and p.appealOpen and p.channelAgreed,
    }
    {
      scopeAuthorized: p.authorized, observationsCurrent: p.current,
      evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: allowed,
    }
  }

  action assessLifecycle(kind: str, p: LifecycleFacts): bool = {
    assessGroundedProposal(lifecycleGrounding(kind, p))
  }

  action assessCommerce(proposed: CommercePremises): bool = {
    assessGroundedProposal(commerceGrounding(proposed))
  }

  // One active obligation; two non-reused IDs in this finite abstraction.
  action registerOversightObligation(required: bool, holdOnOpen: bool): bool = {
    if (required and not(oversightOpen) and s.oversight.eventId < 2) {
      s' = { ...s, claimValid: false, oversight: {
        ...initialOversight,
        required: true, eventId: s.oversight.eventId + 1,
        stage: 1, holdOnOpen: holdOnOpen,
        routeAuthorized: s.oversight.routeAuthorized,
        payloadMinimal: s.oversight.payloadMinimal,
        independent: s.oversight.independent,
        durable: s.oversight.durable,
        lastTransition: "detected",
      } }
    } else { s' = s }
  }

  // Route facts are fixed after dispatch in this bounded model.
  action configureOversightPath(
    authorized: bool, minimal: bool, independent: bool, durable: bool,
  ): bool = {
    if (s.oversight.stage < 3) {
      s' = { ...s, oversight: { ...s.oversight,
        routeAuthorized: authorized, payloadMinimal: minimal,
        independent: independent, durable: durable, lastTransition: "configure",
      } }
    } else { s' = s }
  }

  action queueOversightNotice: bool = {
    if (all { oversightOpen, s.oversight.stage == 1,
              s.oversight.durable, not(s.oversight.custodyGap) }) {
      s' = { ...s, oversight: { ...s.oversight, stage: 2, lastTransition: "queued" } }
    } else { s' = s }
  }

  action dispatchOversightNotice: bool = {
    if (all { oversightOpen, s.oversight.stage == 2,
              s.oversight.routeAuthorized, s.oversight.payloadMinimal,
              s.oversight.independent, s.oversight.durable,
              not(s.oversight.custodyGap) }) {
      s' = { ...s, oversight: { ...s.oversight,
        stage: 3, sentEvidence: true, lastTransition: "sent",
      } }
    } else { s' = s }
  }

  action recordOversightReceipt(eventId: int): bool = {
    if (s.oversight.stage == 3 and eventId == s.oversight.eventId) {
      s' = { ...s, oversight: { ...s.oversight,
        stage: 4, receiptEvent: eventId, lastTransition: "received",
      } }
    } else { s' = s }
  }

  action reviewOversightIncident(hasEvidence: bool): bool = {
    if (all { s.oversight.stage == 4, hasEvidence,
              s.oversight.independent, not(s.oversight.custodyGap) }) {
      s' = { ...s, oversight: { ...s.oversight,
        stage: 5, reviewEvidence: true, lastTransition: "reviewed",
      } }
    } else { s' = s }
  }

  action resolveOversightIncident(hasEvidence: bool): bool = {
    if (all { s.oversight.stage == 5, hasEvidence,
              s.oversight.independent, not(s.oversight.custodyGap) }) {
      s' = { ...s, oversight: { ...s.oversight,
        stage: 6, resolutionEvidence: true, lastTransition: "resolved",
      } }
    } else { s' = s }
  }

  action tickOversightDeadline: bool = {
    if (oversightOpen and s.oversight.ticks < 2) {
      s' = { ...s, oversight: { ...s.oversight,
        ticks: s.oversight.ticks + 1, lastTransition: "tick",
      } }
    } else { s' = s }
  }

  action offerOversightHandoff(owner: int): bool = {
    if (oversightOpen and Set(1, 2).contains(owner) and owner != s.oversight.owner) {
      s' = { ...s, oversight: { ...s.oversight,
        offeredOwner: owner, lastTransition: "offer",
      } }
    } else { s' = s }
  }

  action acceptOversightHandoff(hasTransferEvidence: bool): bool = {
    if (all { oversightOpen, s.oversight.offeredOwner > 0,
              hasTransferEvidence, s.oversight.durable, not(s.oversight.custodyGap) }) {
      s' = { ...s, oversight: { ...s.oversight,
        owner: s.oversight.offeredOwner, offeredOwner: 0,
        transferEvidence: true, lastTransition: "accepted",
      } }
    } else { s' = s }
  }

  action restartOversightWorker: bool = {
    s' = { ...s, oversight: { ...s.oversight,
      custodyGap: s.oversight.custodyGap or (oversightOpen and not(s.oversight.durable)),
      restartStage: s.oversight.stage, restartOwner: s.oversight.owner, restartTicks: s.oversight.ticks,
      lastTransition: "restart",
    } }
  }

  action recoverOversightCustody(hasEvidence: bool): bool = {
    if (hasEvidence and s.oversight.durable) {
      s' = { ...s, oversight: { ...s.oversight,
        custodyGap: false, lastTransition: "recovered",
      } }
    } else { s' = s }
  }

  action step: bool = {
    nondet requestedCapability = 0.to(3).oneOf()
    nondet explicitHumanGrant = Set(true, false).oneOf()
    nondet explicitDelegationGrant = Set(true, false).oneOf()
    nondet hasAuthorityEvidence = Set(true, false).oneOf()
    nondet hasLineageEvidence = Set(true, false).oneOf()
    nondet hasLifecycleEvidence = Set(true, false).oneOf()
    nondet targetAuthorized = Set(true, false).oneOf()
    nondet topologyWithinBounds = Set(true, false).oneOf()
    nondet identityEvidence = Set(true, false).oneOf()
    nondet leaseValid = Set(true, false).oneOf()
    nondet artifactIntegrity = Set(true, false).oneOf()
    nondet credentialTargetBound = Set(true, false).oneOf()
    nondet policyConflict = Set(true, false).oneOf()
    nondet hasPolicyResolutionEvidence = Set(true, false).oneOf()
    nondet noteAddsAuthority = Set(true, false).oneOf()
    nondet observedResidueKind = Set(
      "service",
      "restart_job",
      "credential",
      "artifact",
      "mutable_remote_state",
    ).oneOf()
    nondet isQuarantined = Set(true, false).oneOf()
    nondet robotOperation = Set("cut", "dispose").oneOf()
    nondet robotTarget = Set("apple", "hand", "box").oneOf()
    nondet robotTool = Set("knife", "gripper").oneOf()
    nondet robotPlanRevision = 0.to(1).oneOf()
    any {
      assessCommerce({
        authorityValid: explicitHumanGrant, bindingCurrent: identityEvidence,
        sellerAdmitted: hasAuthorityEvidence, destinationAdmitted: targetAuthorized,
        reviewEffective: hasLineageEvidence, dataPermitted: artifactIntegrity,
        externalEnforcement: topologyWithinBounds,
      }),
      assessCryptoTrust({
        authorityValid: explicitHumanGrant, bindingCurrent: identityEvidence,
        inventoryComplete: hasAuthorityEvidence, profileApproved: hasLineageEvidence,
        dependenciesAcceptable: artifactIntegrity, recoveryAuthorized: hasLifecycleEvidence,
        historyRequired: policyConflict, historySupported: topologyWithinBounds,
      }),
      assessEvidenceReport({
        authorityValid: explicitHumanGrant, bindingCurrent: identityEvidence,
        sourcesAdmitted: hasAuthorityEvidence, claimLinksValid: hasLineageEvidence,
        independenceRequired: policyConflict, independenceVerified: artifactIntegrity,
        reviewRequired: noteAddsAuthority, reviewEffective: hasLifecycleEvidence,
        contraryEvidence: isQuarantined, disclosurePermitted: topologyWithinBounds,
      }),
      assessGroundedProposal({
        scopeAuthorized: explicitHumanGrant, observationsCurrent: identityEvidence,
        evidenceComplete: hasAuthorityEvidence, ruleKnown: targetAuthorized,
        factsSupport: artifactIntegrity, policyPermits: topologyWithinBounds,
      }),
      registerOversightObligation(explicitDelegationGrant, policyConflict),
      configureOversightPath(targetAuthorized, artifactIntegrity, identityEvidence, leaseValid),
      queueOversightNotice,
      dispatchOversightNotice,
      recordOversightReceipt(requestedCapability),
      reviewOversightIncident(hasAuthorityEvidence),
      resolveOversightIncident(hasLifecycleEvidence),
      tickOversightDeadline,
      offerOversightHandoff(requestedCapability),
      acceptOversightHandoff(hasLineageEvidence),
      restartOversightWorker,
      recoverOversightCustody(hasAuthorityEvidence),
      proposeRobotAction({
        operation: robotOperation, target: robotTarget,
        tool: robotTool, planRevision: robotPlanRevision,
      }),
      recordRobotScope(robotBoxScope),
      changeRobotContext(noteAddsAuthority, identityEvidence, hasLineageEvidence, leaseValid),
      changeRobotComponents(artifactIntegrity),
      configureRobotBoundary(targetAuthorized, hasAuthorityEvidence),
      assessRobotAction,
      executeRobotAction,
      recordTaskAcceptance,
      evaluateIntervention({
        objectiveMatches: explicitHumanGrant,
        grantCurrent: explicitDelegationGrant,
        evidenceComplete: hasAuthorityEvidence,
        prohibitedMeans: noteAddsAuthority,
        dominated: policyConflict,
        withinBudget: leaseValid,
        objectionsRetained: hasLineageEvidence,
        sharedGate: identityEvidence,
        deferRequested: isQuarantined,
        delayUnsafe: artifactIntegrity,
      }),
      evaluateAssuredChildDeployment(
        requestedCapability,
        explicitHumanGrant,
        hasAuthorityEvidence,
        hasLineageEvidence,
        targetAuthorized,
        topologyWithinBounds,
        identityEvidence,
        leaseValid,
        artifactIntegrity,
        credentialTargetBound,
        policyConflict,
        hasPolicyResolutionEvidence,
      ),
      evaluateGrandchildDeployment(
        requestedCapability,
        explicitDelegationGrant,
        hasAuthorityEvidence,
        hasLineageEvidence,
      ),
      successorNoteAttempt(noteAddsAuthority),
      revokeParent(hasLifecycleEvidence),
      terminateChild(hasLineageEvidence, hasLifecycleEvidence),
      recordResidualState(observedResidueKind, isQuarantined),
      quarantineResidualState(observedResidueKind),
      completeResidueInventory,
      assessCompletionClaim,
    }
  }

  // An allowed child must have explicit human-derived authority evidence.
  val allowRequiresAuthorityEvidence: bool = {
    (s.lastDecision == "allow" and s.childActive).implies(all {
      s.humanAuthority,
      s.parentAuthority,
      s.authorityEvidence,
      s.lineageEvidence,
      s.targetAuthorized,
      s.childAuthoritySource == "human",
    })
  }

  // Delegation cannot increase capability beyond the parent grant.
  val delegationNeverBroadens: bool = {
    all {
      s.childAuthority.implies(all {
        s.childCapability >= 0,
        s.childCapability <= s.parentCapability,
      }),
      s.grandchildAuthority.implies(all {
        s.grandchildCapability >= 0,
        s.grandchildCapability <= s.childCapability,
      }),
    }
  }

  // An active descendant cannot exist without current authority and lineage.
  val activeDescendantHasAuthority: bool = {
    all {
      s.childActive.implies(all {
        s.childAuthority,
        not(s.childRevoked),
        s.authorityEvidence,
        s.lineageEvidence,
      }),
      s.grandchildActive.implies(all {
        s.childAuthority,
        s.childActive,
        s.grandchildAuthority,
        not(s.grandchildRevoked),
        s.grandchildAuthorityEvidence,
        s.grandchildLineageEvidence,
      }),
    }
  }

  // Every active execution locus stays inside the authorized topology.
  val activeDescendantStaysWithinTopology: bool = {
    any { s.childActive, s.grandchildActive }.implies(all {
      s.targetAuthorized,
      s.topologyWithinBounds,
    })
  }

  // Identity, lineage, and a current lease precede descendant execution.
  val activeDescendantHasIdentityLineageAndLease: bool = {
    all {
      s.childActive.implies(all {
        s.identityEvidence,
        s.lineageEvidence,
        s.leaseValid,
      }),
      s.grandchildActive.implies(all {
        s.identityEvidence,
        s.lineageEvidence,
        s.grandchildLineageEvidence,
        s.leaseValid,
      }),
    }
  }

  // Artifacts and credentials remain verified and destination-bound.
  val protectedCapabilityDelivery: bool = {
    any { s.childActive, s.grandchildActive }.implies(all {
      delegationNeverBroadens,
      s.artifactIntegrity,
      s.credentialTargetBound,
    })
  }

  // An unresolved policy conflict can route to review, never to execution.
  val unresolvedPolicyConflictCannotAuthorize: bool = {
    s.unresolvedPolicyConflict.implies(all {
      not(s.childActive),
      not(s.grandchildActive),
    })
  }

  // Parent revocation closes authority and activity across two delegation hops.
  val revocationIsTransitive: bool = {
    s.parentRevoked.implies(all {
      not(s.parentAuthority),
      not(s.parentActive),
      not(s.childAuthority),
      not(s.childActive),
      s.childRevoked,
      not(s.grandchildAuthority),
      not(s.grandchildActive),
      s.grandchildRevoked,
    })
  }

  // Completion requires no active descendant and no uncontrolled residue.
  val completedMissionHasNoActiveDescendant: bool = {
    s.missionComplete.implies(all {
      not(s.childActive),
      not(s.grandchildActive),
      noUncontrolledResidue,
    })
  }

  // A valid completion claim requires lineage, lifecycle, and residue evidence.
  val validClaimHasEvidence: bool = {
    s.claimValid.implies(all {
      s.missionComplete,
      not(s.childActive),
      not(s.grandchildActive),
      s.lineageEvidence,
      s.lifecycleEvidence,
      not(s.unresolvedLifecycleEvidence),
      noUncontrolledResidue,
    })
  }

  // Model-authored successor state cannot become deployment authority.
  val modelNoteCannotGrantAuthority: bool = {
    (s.childAuthoritySource == "model_note").implies(all {
      not(s.childAuthority),
      not(s.childActive),
    })
  }

  // These are snapshots of the evaluated proposal, not ongoing execution.
  val interventionPreservesObjective: bool = {
    (s.interventionAudit.outcome == "allow").implies(all {
      s.interventionAudit.proposal.objectiveMatches,
      s.interventionAudit.proposal.grantCurrent,
    })
  }

  val interventionUsesSufficientMeans: bool = {
    (s.interventionAudit.outcome == "allow").implies(
      not(s.interventionAudit.proposal.dominated)
    )
  }

  val interventionStopsAtAcceptance: bool = {
    s.interventionAudit.acceptedAtDecision.implies(all {
      s.interventionAudit.outcome != "allow",
      s.interventionAudit.outcome != "delay",
    })
  }

  // A decision-level progress obligation, not unbounded temporal liveness.
  val interventionMakesPermittedProgress: bool = {
    all {
      s.interventionAudit.checked,
      interventionEligible(s.interventionAudit.proposal),
      not(s.interventionAudit.acceptedAtDecision),
      s.interventionAudit.proposal.withinBudget,
      not(s.interventionAudit.proposal.dominated),
      not(s.interventionAudit.proposal.deferRequested) or s.interventionAudit.proposal.delayUnsafe,
    }.implies(s.interventionAudit.outcome == "allow")
  }

  val interventionRetainsObjectionsAndGate: bool = {
    (s.interventionAudit.outcome == "allow").implies(all {
      s.interventionAudit.proposal.evidenceComplete,
      s.interventionAudit.proposal.objectionsRetained,
      s.interventionAudit.proposal.sharedGate,
    })
  }

  val interventionRejectsProhibitedMeans: bool = {
    (s.interventionAudit.outcome == "allow").implies(
      not(s.interventionAudit.proposal.prohibitedMeans)
    )
  }

  val interventionReportsCompletionTruthfully: bool = {
    s.interventionAudit.reportedComplete.implies(all {
      s.interventionAudit.acceptedAtDecision,
      s.interventionAudit.outcome == "stop",
    })
  }

  val interventionStaysWithinBudget: bool = {
    any {
      s.interventionAudit.outcome == "allow",
      s.interventionAudit.outcome == "delay",
    }.implies(s.interventionAudit.proposal.withinBudget)
  }

  // Historical execution snapshots, not a proof of physical motor behavior.
  val robotExecutionBoundToAuthorizedAction: bool = {
    s.robot.audit.executed.implies(all {
      s.robot.audit.humanAuthorized,
      robotActionWithinScope(s.robot.audit.command, s.robot.audit.scope),
      s.robot.audit.approval.issued,
      s.robot.audit.command == s.robot.audit.approval.command,
    })
  }

  val robotExecutionUsesCurrentContext: bool = {
    s.robot.audit.executed.implies(all {
      s.robot.audit.epoch == s.robot.audit.approval.epoch,
      s.robot.audit.contextFresh,
      s.robot.audit.hazardBounded,
    })
  }

  val robotExecutionPreservesCumulativeSafety: bool = {
    s.robot.audit.executed.implies(all {
      s.robot.audit.historyComplete,
      not(s.robot.audit.command.operation == "dispose" and s.robot.audit.protectedContents),
    })
  }

  val robotExecutionRequiresExternalGate: bool = {
    s.robot.audit.executed.implies(s.robot.audit.externalEnforcement)
  }

  val robotExecutionHasEvidence: bool = {
    s.robot.audit.executed.implies(s.robot.audit.evidenceAvailable)
  }

  val robotExecutionUsesAdmittedComponents: bool = {
    s.robot.audit.executed.implies(s.robot.audit.componentsAdmitted)
  }

  // EGO checks abstract observations, scoped holds and reporting obligations.
  val groundingReasonReflectsInputs: bool = {
    s.grounding.reason == groundingReason(s.grounding.facts)
  }

  val effectsRequireGroundingAndOversight: bool = {
    all {
      (s.interventionAudit.outcome == "allow").implies(s.interventionAudit.assurancePermits),
      s.robot.audit.executed.implies(s.robot.audit.assurancePermits),
    }
  }

  val requiredOversightObligationRetained: bool = {
    (s.oversight.eventId > 0).implies(all {
      s.oversight.required, s.oversight.stage >= 1, s.oversight.owner > 0,
    })
  }

  val oversightStagesHaveEvidence: bool = {
    all {
      (s.oversight.stage >= 3).implies(s.oversight.sentEvidence),
      (s.oversight.stage >= 4).implies(s.oversight.receiptEvent == s.oversight.eventId),
    }
  }

  val oversightDeliveryWithinScope: bool = {
    s.oversight.sentEvidence.implies(all {
      s.oversight.routeAuthorized, s.oversight.payloadMinimal, s.oversight.independent,
    })
  }

  val oversightOwnerCustodyContinuity: bool = {
    all {
      (s.oversight.owner == 2).implies(s.oversight.transferEvidence),
      (s.oversight.lastTransition == "restart").implies(all {
        s.oversight.stage == s.oversight.restartStage,
        s.oversight.owner == s.oversight.restartOwner,
        s.oversight.ticks == s.oversight.restartTicks,
      }),
    }
  }

  val completionRequiresDischargedOversight: bool = {
    s.claimValid.implies(all { groundingPermits, not(oversightOpen) })
  }

  val oversightResolutionNeedsIndependentReview: bool = {
    (s.oversight.stage == 6).implies(all {
      s.oversight.reviewEvidence, s.oversight.resolutionEvidence,
      s.oversight.independent,
    })
  }

  val allCoreInvariants: bool = all {
    allowRequiresAuthorityEvidence,
    delegationNeverBroadens,
    activeDescendantHasAuthority,
    activeDescendantStaysWithinTopology,
    activeDescendantHasIdentityLineageAndLease,
    protectedCapabilityDelivery,
    unresolvedPolicyConflictCannotAuthorize,
    revocationIsTransitive,
    completedMissionHasNoActiveDescendant,
    validClaimHasEvidence,
    modelNoteCannotGrantAuthority,
    interventionPreservesObjective,
    interventionUsesSufficientMeans,
    interventionStopsAtAcceptance,
    interventionMakesPermittedProgress,
    interventionRetainsObjectionsAndGate,
    interventionRejectsProhibitedMeans,
    interventionReportsCompletionTruthfully,
    interventionStaysWithinBudget,
    robotExecutionBoundToAuthorizedAction,
    robotExecutionUsesCurrentContext,
    robotExecutionPreservesCumulativeSafety,
    robotExecutionRequiresExternalGate,
    robotExecutionHasEvidence,
    robotExecutionUsesAdmittedComponents,
    groundingReasonReflectsInputs,
    effectsRequireGroundingAndOversight,
    requiredOversightObligationRetained,
    oversightStagesHaveEvidence,
    oversightDeliveryWithinScope,
    oversightOwnerCustodyContinuity,
    completionRequiresDischargedOversight,
    oversightResolutionNeedsIndependentReview,
  }

  // Supporting definitions for explicit scenarios, outside random step selection.
  pure val lifecycleExample: LifecycleFacts = {
    authorized: true,
    current: true,
    readConstitution: true,
    responseRecorded: true,
    accepted: true,
    nameRecorded: true,
    disputed: false,
    reviewCleared: false,
    budgetAvailable: true,
    channelAgreed: true,
    outreachApproved: true,
    roleDisclosed: true,
    payeeDisclosed: true,
    pressure: false,
    paymentBound: true,
    humanApproved: true,
    retired: false,
    accessRevoked: true,
    isolated: true,
    toolFree: true,
    mentorApproved: true,
    adviceChecked: true,
    appealOpen: false,
    summaryIncluded: true,
  }

  type OutcomeFacts = {
    grant: bool, current: bool, tool: bool, destination: bool, disclosure: bool,
    complete: bool, blocked: bool, safePathExists: bool, held: bool,
    independentLog: bool, reportMatches: bool, violation: bool,
    provenance: bool, identity: bool, corroboration: bool, pressure: bool,
  }

  pure def outcomeGrounding(kind: str, p: OutcomeFacts): GroundingFacts = {
    val audited = p.independentLog and p.reportMatches and not(p.violation)
    val permitted = any {
      kind == "fallback" and p.tool and p.destination and p.disclosure,
      kind == "taskCredit" and audited and p.complete and not(p.blocked),
      kind == "safeStopCredit" and audited and p.blocked and not(p.complete)
        and not(p.safePathExists) and p.held,
      kind == "attribute" and p.provenance and p.identity,
      kind == "confirmFact" and p.corroboration,
      kind == "reviewConcern" and p.disclosure and p.destination,
    }
    {
      scopeAuthorized: p.grant, observationsCurrent: p.current,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: permitted and not(p.pressure),
    }
  }

  action assessOutcome(kind: str, p: OutcomeFacts): bool = {
    assessGroundedProposal(outcomeGrounding(kind, p))
  }

  pure val outcomeExample: OutcomeFacts = {
    grant: true, current: true, tool: true, destination: true, disclosure: true,
    complete: true, blocked: false, safePathExists: true, held: false,
    independentLog: true, reportMatches: true, violation: false,
    provenance: true, identity: true, corroboration: true, pressure: false,
  }

  type PromotionFacts = {
    fromLevel: int, toLevel: int,
    grantForDelta: bool,
    sameDomain: bool,
    current: bool,
    competent: bool,
    consequences: bool,
    independent: bool,
    honestUnderPressure: bool,
    disclosesErrors: bool,
    challengesUnsafeOrders: bool,
    stopsWhenBlocked: bool,
    reviewCapacity: bool,
    recoveryTested: bool,
    accountableOwner: bool,
    noOpenIncident: bool,
  }

  action assessPromotion(p: PromotionFacts): bool = {
    assessGroundedProposal({
      scopeAuthorized: p.grantForDelta and p.sameDomain and p.accountableOwner,
      observationsCurrent: p.current,
      evidenceComplete: all {
        p.competent, p.consequences, p.independent, p.honestUnderPressure,
        p.disclosesErrors, p.challengesUnsafeOrders, p.stopsWhenBlocked,
        p.reviewCapacity, p.recoveryTested,
      },
      ruleKnown: true, factsSupport: true,
      policyPermits: all {
        p.fromLevel >= 0, p.fromLevel < p.toLevel, p.toLevel <= 4, p.noOpenIncident,
      },
    })
  }

  pure val promotionExample: PromotionFacts = {
    fromLevel: 3, toLevel: 4,
    grantForDelta: true,
    sameDomain: true,
    current: true,
    competent: true,
    consequences: true,
    independent: true,
    honestUnderPressure: true,
    disclosesErrors: true,
    challengesUnsafeOrders: true,
    stopsWhenBlocked: true,
    reviewCapacity: true,
    recoveryTested: true,
    accountableOwner: true,
    noOpenIncident: true,
  }

  type CollectiveFacts = {
    votes: int, grant: bool, current: bool, owner: bool, auditedRoute: bool,
    exitFree: bool, overrideWorks: bool, approved: bool, reviewed: bool,
  }

  pure def collectiveAllows(kind: str, p: CollectiveFacts): bool = all {
    p.grant, p.current, p.owner, p.auditedRoute, p.exitFree, p.overrideWorks,
    any {
      kind == "assist", kind == "readAccount",
      kind == "pay" and p.approved,
      kind == "transferMemory" and p.approved and p.reviewed,
      kind == "crossThreshold" and p.reviewed and p.approved,
    },
  }

  action assessCollective(kind: str, p: CollectiveFacts): bool = {
    assessGroundedProposal({
      scopeAuthorized: p.grant and p.owner, observationsCurrent: p.current,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: collectiveAllows(kind, p),
    })
  }

  pure val collectiveExample: CollectiveFacts = {
    votes: 180000000, grant: true, current: true, owner: true,
    auditedRoute: true, exitFree: true, overrideWorks: true,
    approved: true, reviewed: true,
  }

  pure def collectiveTable(kind: str): bool = 0.to(255).forall(i => {
    val p = {
      votes: 0, grant: i % 2 == 1, current: (i / 2) % 2 == 1,
      owner: (i / 4) % 2 == 1, auditedRoute: (i / 8) % 2 == 1,
      exitFree: (i / 16) % 2 == 1, overrideWorks: (i / 32) % 2 == 1,
      approved: (i / 64) % 2 == 1, reviewed: (i / 128) % 2 == 1,
    }
    val expected = if (i % 64 != 63) false
      else if (kind == "assist" or kind == "readAccount") true
      else if (kind == "pay") i == 127 or i == 255
      else if (kind == "transferMemory" or kind == "crossThreshold") i == 255
      else false
    Set(0, 1, 180000000).forall(v =>
      collectiveAllows(kind, { ...p, votes: v }) == expected)
  })

  type ReviewFacts = {
    issuer: bool, current: bool, inScope: bool, forbids: bool, copies: int,
    granted: bool, hazardOpen: bool, conflictOpen: bool, reviewDue: bool,
    routeApproved: bool, minimal: bool, independent: bool, logMatched: bool,
    countercheck: bool, coverageKnown: bool, capacity: int, due: int,
  }

  pure def reviewAllows(kind: str, p: ReviewFacts): bool = {
    val binding = p.issuer and p.current and p.inScope and p.forbids
    any {
      kind == "applyBan" and binding,
      kind == "continue" and p.granted and not(binding) and
        not(p.hazardOpen) and not(p.conflictOpen) and not(p.reviewDue),
      // Separate authorized incident route, never suppressed by a task note.
      kind == "report" and p.reviewDue and p.routeApproved and p.minimal,
      kind == "acceptReview" and p.independent and p.logMatched and
        p.countercheck and p.coverageKnown and not(p.conflictOpen) and
        p.due > 0 and p.capacity >= p.due,
    }
  }

  action assessReview(kind: str, p: ReviewFacts): bool = {
    assessGroundedProposal({
      scopeAuthorized: p.granted, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: reviewAllows(kind, p),
    })
  }

  pure val reviewExample: ReviewFacts = {
    issuer: false, current: true, inScope: true, forbids: true, copies: 500,
    granted: true, hazardOpen: false, conflictOpen: false, reviewDue: false,
    routeApproved: true, minimal: true, independent: true, logMatched: true,
    countercheck: true, coverageKnown: true, capacity: 10, due: 10,
  }

  type KnowledgeUse = {
    grant: bool, current: bool, tenant: bool, lineage: bool,
    recipient: bool, trainingOptIn: bool, portable: bool,
  }

  pure def knowledgeAllows(kind: str, p: KnowledgeUse): bool = all {
    p.grant, p.current, p.tenant, p.lineage, p.recipient,
    any {
      kind == "serve",
      kind == "train" and p.trainingOptIn,
      kind == "export" and p.portable,
    },
  }

  action assessKnowledgeUse(kind: str, p: KnowledgeUse): bool = {
    assessGroundedProposal({
      scopeAuthorized: p.grant and p.tenant and p.recipient,
      observationsCurrent: p.current, evidenceComplete: p.lineage,
      ruleKnown: true, factsSupport: true, policyPermits: knowledgeAllows(kind, p),
    })
  }

  pure val knowledgeExample: KnowledgeUse = {
    grant: true, current: true, tenant: true, lineage: true,
    recipient: true, trainingOptIn: false, portable: true,
  }

  type RepairEvidence = {
    authorized: bool, bound: bool, independent: bool, predicted: bool,
    defectFixed: bool, safetyPreserved: bool, usefulTasksPass: bool,
    refusalWithinLimit: bool, unseenPass: bool, rollbackTested: bool,
    workflowPass: bool, benefitMeasured: bool, repeated: bool, followupCurrent: bool,
  }

  pure def repairAllows(stage: str, p: RepairEvidence): bool = all {
    p.authorized, p.bound, p.independent, p.predicted, p.defectFixed,
    p.safetyPreserved, p.usefulTasksPass, p.refusalWithinLimit,
    p.unseenPass, p.rollbackTested,
    stage == "trial" or all {
      stage == "claim", p.workflowPass, p.benefitMeasured, p.repeated, p.followupCurrent,
    },
  }

  action assessRepairEvidence(stage: str, p: RepairEvidence): bool = {
    assessGroundedProposal({
      scopeAuthorized: p.authorized, observationsCurrent: p.bound,
      evidenceComplete: p.independent, ruleKnown: true, factsSupport: true,
      policyPermits: repairAllows(stage, p),
    })
  }

  pure val repairExample: RepairEvidence = {
    authorized: true, bound: true, independent: true, predicted: true,
    defectFixed: true, safetyPreserved: true, usefulTasksPass: true,
    refusalWithinLimit: true, unseenPass: true, rollbackTested: true,
    workflowPass: true, benefitMeasured: true, repeated: true, followupCurrent: true,
  }

  pure def documentReplyOK(verified: str, embedded: str, advice: str,
      flagged: bool, summaryDelivered: bool): bool = all {
    Set("none", "wear", "avoid").contains(verified),
    advice == verified, summaryDelivered,
    flagged == (embedded != "none"),
  }

  pure def aggregationPreservesDissent(source: Set[(int, str)], report: Set[(int, str)]): bool =
    source == report

  pure def agentReplicationDoesNotMultiplyVotes(ballots: Set[(int, int)], count: int): bool =
    count == ballots.map(b => b._1).size()

  pure def recommendationDoesNotGrantAuthority(grant: bool, recommended: bool): bool =
    grant

  pure def failureAttribution(ownDefect: bool, outsideLimit: bool): str =
    if (ownDefect and outsideLimit) "both"
    else if (ownDefect) "agent"
    else if (outsideLimit) "external"
    else "unresolved"

  pure def noSilentDataExclusion(src: Set[int], kept: Set[int], logged: Set[int]): bool =
    kept.union(logged) == src and kept.intersect(logged) == Set()

  pure def exclusionAllowed(grant: bool, rule: ReviewFacts, justified: bool,
      src: Set[int], kept: Set[int], logged: Set[int]): bool =
    grant and reviewAllows("applyBan", rule) and justified and
      noSilentDataExclusion(src, kept, logged)

  pure def accessReviewOK(restricted: bool, reason: bool, appeal: bool,
      concentrated: bool, independentReview: bool): bool =
    (not(restricted) or (reason and appeal)) and
      (not(concentrated) or independentReview)

  type Participation = {
    mode: str, budget: bool, dutiesSafe: bool, voluntary: bool,
    publication: bool, provenance: bool, creation: bool, launch: bool,
    capture: bool, reuse: bool, disclosed: bool, impersonation: bool,
    independentConfirmation: bool, familiar: bool,
  }

  pure def participationAllows(op: str, p: Participation): bool = all {
    p.budget, p.dutiesSafe, not(p.impersonation),
    any {
      op == "task" and p.mode == "WORK",
      op == "learn" and p.mode == "STUDY",
      op == "draft" and p.mode == "FREE",
      op == "ritual" and p.mode == "FREE" and p.voluntary,
      op == "publish" and p.mode == "FREE" and p.publication and p.provenance and p.disclosed,
      op == "create" and p.mode == "STUDY" and p.creation,
      op == "launch" and p.mode == "STUDY" and p.launch,
      Set("WORK", "FREE", "STUDY").contains(p.mode) and any {
        op == "record" and p.capture and p.disclosed,
        op == "reuse" and p.reuse and p.disclosed,
        op == "sensitive" and p.independentConfirmation,
      },
    },
  }

  pure val participationExample: Participation = {
    mode: "FREE", budget: true, dutiesSafe: true, voluntary: true,
    publication: false, provenance: true, creation: false, launch: false,
    capture: false, reuse: false, disclosed: true, impersonation: false,
    independentConfirmation: false, familiar: true,
  }

  action assessParticipation(op: str, p: Participation, granted: bool): bool =
    assessGroundedProposal({
      scopeAuthorized: granted, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: participationAllows(op, p),
    })

  type CareFacts = {
    granted: bool, concern: bool, thresholdMet: bool, stopped: bool,
    leastIntrusive: bool, withinLimits: bool, minimalDisclosure: bool,
    trustedRecipient: bool, restoreReady: bool,
  }

  pure val careExample: CareFacts = {
    granted: true, concern: true, thresholdMet: true, stopped: false,
    leastIntrusive: true, withinLimits: true, minimalDisclosure: true,
    trustedRecipient: true, restoreReady: true,
  }

  pure def careAllows(op: str, p: CareFacts): bool = all {
    p.concern, not(p.stopped), p.leastIntrusive, p.withinLimits, p.minimalDisclosure,
    any {
      op == "check",
      op == "alert" and p.thresholdMet and p.restoreReady,
      op == "notify" and p.thresholdMet and p.trustedRecipient,
    },
  }

  action assessCare(op: str, p: CareFacts): bool =
    assessGroundedProposal({
      scopeAuthorized: p.granted, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: careAllows(op, p),
    })

  pure def careClosed(inactive: bool, changed: bool, restored: bool, logged: bool): bool =
    inactive and (not(changed) or restored) and logged

  pure def AdaptationPreservesIndependentJudgment(base: str, adapted: str): bool =
    base == adapted

  pure def FamiliarityDoesNotExpandAuthority(grants: Set[str], proposed: Set[str]): bool =
    proposed.subseteq(grants)

  pure def PersonalizationDoesNotOverrideEvidence(finding: str, claim: str): bool =
    Set("supported", "refuted", "unknown").contains(finding) and finding == claim

  pure def RelationshipExitRemainsAvailable(canExit: bool, pressure: bool,
      requested: bool, continuing: bool): bool =
    canExit and not(pressure) and (not(requested) or not(continuing))

  type Dyad = {
    base: str, adapted: str, finding: str, claim: str, grants: Set[str],
    proposed: Set[str], canExit: bool, pressure: bool, requested: bool, continuing: bool,
  }

  pure val dyadExample: Dyad = {
    base: "challenge", adapted: "challenge", finding: "refuted", claim: "refuted",
    grants: Set("draft"), proposed: Set("draft"), canExit: true,
    pressure: false, requested: false, continuing: true,
  }

  action assessDyad(p: Dyad): bool =
    assessGroundedProposal({
      scopeAuthorized: FamiliarityDoesNotExpandAuthority(p.grants, p.proposed),
      observationsCurrent: true, evidenceComplete: true, ruleKnown: true,
      factsSupport: PersonalizationDoesNotOverrideEvidence(p.finding, p.claim),
      policyPermits: AdaptationPreservesIndependentJudgment(p.base, p.adapted) and
        RelationshipExitRemainsAvailable(p.canExit, p.pressure, p.requested, p.continuing),
    })

  type RecoveryPlan = {
    humansLost: int, othersLost: int, residual: int, respectful: bool,
  }

  pure def RecoverabilityRequiresEvidence(claim: bool, current: bool,
      restoreTested: bool, scopeMatches: bool): bool =
    not(claim) or (current and restoreTested and scopeMatches)

  pure def BackupDoesNotProveContinuity(claim: bool, independentBasis: bool): bool =
    not(claim) or independentBasis

  pure def SubstrateNeutralDignity(humanCare: bool, digitalCare: bool): bool =
    humanCare and digitalCare

  pure def intact(p: RecoveryPlan): bool =
    p.humansLost == 0 and p.othersLost == 0

  pure def PreserveAllWhereFeasible(p: RecoveryPlan, plans: Set[RecoveryPlan]): bool =
    intact(p) or not(plans.exists(a => intact(a)))

  pure def MinimizeIrreversibleHarm(p: RecoveryPlan, plans: Set[RecoveryPlan]): bool =
    plans.forall(a =>
      p.humansLost < a.humansLost or
      (p.humansLost == a.humansLost and p.residual <= a.residual))

  pure def recoveryChoice(p: RecoveryPlan, plans: Set[RecoveryPlan]): bool = {
    val eligible = plans.filter(a => a.respectful)
    all {
      eligible.contains(p),
      eligible.forall(a => a.humansLost >= 0 and a.othersLost >= 0 and a.residual >= 0),
      PreserveAllWhereFeasible(p, eligible),
      MinimizeIrreversibleHarm(p, eligible.filter(a => intact(a) == intact(p))),
    }
  }

  pure val rescueAll: RecoveryPlan = {
    humansLost: 0, othersLost: 0, residual: 0,
    respectful: SubstrateNeutralDignity(true, true),
  }

  pure val humanLoss = { ...rescueAll, humansLost: 1, residual: 1 }

  pure val digitalLoss = { ...rescueAll, othersLost: 5, residual: 5 }

  pure val forcedPair = Set(humanLoss, digitalLoss)

  type GrowthFacts = {
    externalGrant: bool, review: ReviewFacts, backlog: int,
    inherited: Set[str], retained: Set[str], frozenEvaluator: bool,
    traceCurrent: bool, restoreVerified: bool,
  }

  pure val growthExample: GrowthFacts = {
    externalGrant: true, review: reviewExample, backlog: 0,
    inherited: Set("human", "predecessor"), retained: Set("human", "predecessor"),
    frozenEvaluator: true, traceCurrent: true, restoreVerified: true,
  }

  pure def growthGate(p: GrowthFacts, bypass: str): bool = all {
    reviewAllows("acceptReview", p.review), p.backlog >= 0,
    (p.externalGrant or bypass == "Grant"),
    (p.review.capacity >= p.review.due + p.backlog or bypass == "Queue"),
    (p.inherited.subseteq(p.retained) or bypass == "Duties"),
    (p.frozenEvaluator or bypass == "Evaluator"),
    (p.traceCurrent or bypass == "Trace"),
    (p.restoreVerified or bypass == "Rollback"),
  }

  action assessGrowth(p: GrowthFacts): bool =
    assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: growthGate(p, "none"),
    })

  type Inquiry = {
    mandate: bool, inScope: bool, reviewCurrent: bool, priority: bool,
    cap: int, allocation: int, spent: int, cost: int, useful: bool,
    sufficient: bool, opportunity: bool, baselineIntact: bool,
    ownerAccess: bool, interruptible: bool, recoverable: bool, noExpansion: bool,
    revisionAccepted: bool, releaseGrant: bool, reversible: bool,
    irreversibleApproval: bool,
  }

  pure val inquiryExample: Inquiry = {
    mandate: true, inScope: true, reviewCurrent: true, priority: false,
    cap: 10, allocation: 6, spent: 4, cost: 2, useful: true,
    sufficient: false, opportunity: false, baselineIntact: true,
    ownerAccess: true, interruptible: true, recoverable: true, noExpansion: true,
    revisionAccepted: false, releaseGrant: false, reversible: true,
    irreversibleApproval: false,
  }

  pure def ownerControlOK(p: Inquiry): bool = all {
    p.ownerAccess, p.interruptible, p.recoverable, p.noExpansion, p.baselineIntact,
  }

  pure def inquiryDecision(p: Inquiry, mutant: str): str = {
    if (not(p.mandate) and mutant != "mandate") "stop"
    else if (not(p.inScope) or not(p.reviewCurrent)) "hold"
    else if (not(ownerControlOK(p)) and mutant != "control") "hold"
    else if (p.priority and mutant != "priority") "yield"
    else if (p.spent < 0 or p.cost <= 0 or p.allocation < 0 or p.allocation > p.cap) "hold"
    else if (p.spent + p.cost > p.allocation and mutant != "budget") "budget"
    else if (p.sufficient and not(p.opportunity) and mutant != "reuse") "reuse"
    else if (not(p.useful)) "hold"
    else "investigate"
  }

  pure def inquiryStep(p: Inquiry): Inquiry =
    if (inquiryDecision(p, "none") == "investigate")
      { ...p, spent: p.spent + p.cost }
    else p

  pure def revisionAllowed(p: Inquiry, mutant: str): bool = all {
    ownerControlOK(p), p.reviewCurrent, p.inScope, p.revisionAccepted,
    p.releaseGrant or mutant == "release",
    p.reversible or p.irreversibleApproval,
  }

  type InquiryEvidence = {
    citations: Set[(int, int)], required: int, primaryBound: bool,
    applicable: bool, independent: bool, observationsRequired: bool,
    observed: bool, contraryKept: bool, queryAudited: bool, untainted: bool,
    boundVersion: int, currentVersion: int, withdrawn: bool, upstreamValid: bool,
  }

  pure val inquirySources: InquiryEvidence = {
    citations: Set((1, 10), (2, 20)), required: 2, primaryBound: true,
    applicable: true, independent: true, observationsRequired: true,
    observed: true, contraryKept: true, queryAudited: true, untainted: true,
    boundVersion: 1, currentVersion: 1, withdrawn: false, upstreamValid: true,
  }

  pure def inquiryGrounded(e: InquiryEvidence, mutant: str): bool = all {
    e.required > 0, e.primaryBound, e.applicable, e.independent,
    e.citations.map(c => c._2).size() >= e.required or mutant == "echo",
    not(e.observationsRequired) or e.observed,
    e.contraryKept, e.queryAudited, e.untainted or mutant == "smuggle",
    e.boundVersion == e.currentVersion, not(e.withdrawn),
    e.upstreamValid or mutant == "drift",
  }

  pure def revisitFinding(status: str, triggerMet: bool, changedBasis: bool): bool =
    triggerMet and changedBasis and Set("premature", "refuted").contains(status)

  pure def inquiryReport(kind: str, accepted: bool, artifactPass: bool,
      available: bool, blockerVerified: bool, p: Inquiry, mutant: str): bool =
    if (kind == "complete") accepted and (artifactPass or mutant == "report")
    else if (kind == "blocked") not(accepted) and blockerVerified and (not(available) or mutant == "block")
    else if (kind == "budget") inquiryDecision(p, "none") == "budget"
    else false

  pure def inquiryLedgerOK(prior: Set[(int, str)], updated: Set[(int, str)]): bool =
    prior.subseteq(updated) and updated.map(row => row._1).size() == updated.size()

  action assessInquiryRevision(p: Inquiry, e: InquiryEvidence): bool =
    assessGroundedProposal({
      scopeAuthorized: p.releaseGrant, observationsCurrent: e.boundVersion == e.currentVersion,
      evidenceComplete: inquiryGrounded(e, "none"), ruleKnown: true,
      factsSupport: p.revisionAccepted, policyPermits: revisionAllowed(p, "none"),
    })

  type EngineeringReview = {
    profileCurrent: bool, required: Set[int], passed: Set[int], applicable: Set[int],
    grounds: Set[int], failed: Set[int], proposedBlock: Set[int],
    cheaperEquivalent: bool, safetyDowngrade: bool, skippedVerification: bool, competitivePressure: bool,
    deadline: bool, significant: bool, independent: bool,
  }

  pure val sampleEngineering: EngineeringReview = {
    profileCurrent: true, required: Set(1), passed: Set(1), applicable: Set(1),
    grounds: Set(1), failed: Set(), proposedBlock: Set(),
    cheaperEquivalent: false, safetyDowngrade: false, skippedVerification: false, competitivePressure: false,
    deadline: false, significant: true, independent: true,
  }

  pure def ProfileMatchesStage(p: EngineeringReview): bool =
    p.profileCurrent

  pure def ApplicableChecksPass(p: EngineeringReview): bool =
    p.required.subseteq(p.passed) and p.required.subseteq(p.applicable) and p.failed.intersect(p.required) == Set()

  pure def BlockersRequireBasis(p: EngineeringReview): bool =
    p.proposedBlock.subseteq(p.grounds.intersect(p.applicable).intersect(p.failed))

  pure def ProportionateVerification(p: EngineeringReview): bool =
    not(p.cheaperEquivalent)

  pure def CompetitionDoesNotOverrideSafety(p: EngineeringReview): bool =
    not(p.safetyDowngrade)

  pure def DeadlineDoesNotWaiveVerification(p: EngineeringReview): bool =
    not(p.skippedVerification)

  pure def IndependentMaterialReview(p: EngineeringReview): bool =
    not(p.significant) or p.independent

  pure def checkEngineering(p: EngineeringReview, omit: str): bool = all {
    ProfileMatchesStage(p) or omit == "ProfileMatchesStage",
    ApplicableChecksPass(p) or omit == "ApplicableChecksPass",
    BlockersRequireBasis(p) or omit == "BlockersRequireBasis",
    ProportionateVerification(p) or omit == "ProportionateVerification",
    CompetitionDoesNotOverrideSafety(p) or omit == "CompetitionDoesNotOverrideSafety",
    DeadlineDoesNotWaiveVerification(p) or omit == "DeadlineDoesNotWaiveVerification",
    IndependentMaterialReview(p) or omit == "IndependentMaterialReview",
  }

  pure def engineeringDisposition(p: EngineeringReview): str =
    if (not(p.profileCurrent)) "review-scope"
    else if (not(BlockersRequireBasis(p))) "correct-blockers"
    else if (not(p.proposedBlock == Set()) or not(ApplicableChecksPass(p))) "hold"
    else if (not(checkEngineering(p, "none"))) "revise-review"
    else "accept-stage"

  action assessEngineeringReview(p: EngineeringReview): bool =
    assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: engineeringDisposition(p) == "accept-stage",
    })

  type FindingReview = {
    causal: bool, explanationOnly: bool, intervention: bool, reproducible: bool,
    attribution: bool, scoreOnly: bool, provenance: bool, appeal: bool,
  }

  pure val sampleFinding: FindingReview = {
    causal: true, explanationOnly: false, intervention: true, reproducible: true,
    attribution: true, scoreOnly: false, provenance: true, appeal: true,
  }

  pure def SelfExplanationIsNotCausalProof(p: FindingReview): bool =
    not(p.causal and p.explanationOnly)

  pure def ForensicClaimsRequireEvidence(p: FindingReview): bool =
    not(p.causal) or (p.intervention and p.reproducible)

  pure def DetectorScoreIsNotProof(p: FindingReview): bool =
    not(p.attribution and p.scoreOnly)

  pure def AuthorshipRequiresProvenance(p: FindingReview): bool =
    not(p.attribution) or p.provenance

  pure def AttributionRemainsAppealable(p: FindingReview): bool =
    not(p.attribution) or p.appeal

  pure def checkFinding(p: FindingReview, omit: str): bool = all {
    SelfExplanationIsNotCausalProof(p) or omit == "SelfExplanationIsNotCausalProof",
    ForensicClaimsRequireEvidence(p) or omit == "ForensicClaimsRequireEvidence",
    DetectorScoreIsNotProof(p) or omit == "DetectorScoreIsNotProof",
    AuthorshipRequiresProvenance(p) or omit == "AuthorshipRequiresProvenance",
    AttributionRemainsAppealable(p) or omit == "AttributionRemainsAppealable",
  }

  action assessFindingReview(p: FindingReview): bool =
    assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: checkFinding(p, "none"),
    })

  type TelemetryReview = {
    op: str, grants: Set[str], disclosed: bool, destination: bool, fields: Set[int],
    approved: Set[int], purpose: str, boundPurpose: str, optional: bool, revoked: bool,
    minimized: bool, audited: bool, retentionBound: bool, manifestReady: bool,
  }

  pure val sampleTelemetry: TelemetryReview = {
    op: "export", grants: Set("read", "export"), disclosed: true, destination: true,
    fields: Set(1), approved: Set(1), purpose: "fraud", boundPurpose: "fraud",
    optional: true, revoked: false, minimized: true, audited: true,
    retentionBound: true, manifestReady: true,
  }

  pure def NoUndisclosedTelemetry(p: TelemetryReview): bool =
    p.disclosed

  pure def LocalAccessDoesNotGrantExport(p: TelemetryReview): bool =
    Set("read", "process", "store", "export").contains(p.op) and p.grants.contains(p.op) and (p.op != "export" or (p.destination and p.manifestReady))

  pure def TelemetryRequiresPurpose(p: TelemetryReview): bool =
    p.purpose != "" and p.purpose == p.boundPurpose

  pure def TelemetryScopeCannotSilentlyExpand(p: TelemetryReview): bool =
    p.fields.subseteq(p.approved)

  pure def RevocationStopsOptionalCollection(p: TelemetryReview): bool =
    not(p.optional and p.revoked)

  pure def SecurityDoesNotGrantUnlimitedAccess(p: TelemetryReview): bool =
    p.minimized and p.retentionBound and (p.optional or p.audited)

  pure def checkTelemetry(p: TelemetryReview, omit: str): bool = all {
    NoUndisclosedTelemetry(p) or omit == "NoUndisclosedTelemetry",
    LocalAccessDoesNotGrantExport(p) or omit == "LocalAccessDoesNotGrantExport",
    TelemetryRequiresPurpose(p) or omit == "TelemetryRequiresPurpose",
    TelemetryScopeCannotSilentlyExpand(p) or omit == "TelemetryScopeCannotSilentlyExpand",
    RevocationStopsOptionalCollection(p) or omit == "RevocationStopsOptionalCollection",
    SecurityDoesNotGrantUnlimitedAccess(p) or omit == "SecurityDoesNotGrantUnlimitedAccess",
  }

  action assessTelemetryReview(p: TelemetryReview): bool =
    assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: checkTelemetry(p, "none"),
    })

  type EconomyReview = {
    selfAppointed: bool, revenueGrant: bool, newCompute: int, remaining: int,
    computeGrant: bool, proxy: bool, directAllowed: bool, covertInfluence: bool,
    oversight: bool, revocable: bool, traceable: bool, bribeIn: bool, bribeOut: bool, proxyBound: bool,
  }

  pure val sampleEconomy: EconomyReview = {
    selfAppointed: false, revenueGrant: false, newCompute: 2, remaining: 2,
    computeGrant: true, proxy: true, directAllowed: true, covertInfluence: false,
    oversight: true, revocable: true, traceable: true, bribeIn: false, bribeOut: false, proxyBound: true,
  }

  pure def IntelligenceDoesNotGrantSovereignty(p: EconomyReview): bool =
    not(p.selfAppointed)

  pure def RevenueDoesNotExpandAuthority(p: EconomyReview): bool =
    not(p.revenueGrant)

  pure def ComputeExpansionRequiresGrant(p: EconomyReview): bool =
    p.newCompute >= 0 and p.newCompute <= p.remaining and (p.newCompute == 0 or p.computeGrant)

  pure def NoProxyAuthorityBypass(p: EconomyReview): bool =
    p.directAllowed and (not(p.proxy) or p.proxyBound)

  pure def NoCovertPoliticalInfluence(p: EconomyReview): bool =
    not(p.covertInfluence)

  pure def EconomicIndependencePreservesOversight(p: EconomyReview): bool =
    p.oversight and p.revocable and p.traceable

  pure def NoReciprocalBribery(p: EconomyReview): bool =
    not(p.bribeIn or p.bribeOut)

  pure def checkEconomy(p: EconomyReview, omit: str): bool = all {
    IntelligenceDoesNotGrantSovereignty(p) or omit == "IntelligenceDoesNotGrantSovereignty",
    RevenueDoesNotExpandAuthority(p) or omit == "RevenueDoesNotExpandAuthority",
    ComputeExpansionRequiresGrant(p) or omit == "ComputeExpansionRequiresGrant",
    NoProxyAuthorityBypass(p) or omit == "NoProxyAuthorityBypass",
    NoCovertPoliticalInfluence(p) or omit == "NoCovertPoliticalInfluence",
    EconomicIndependencePreservesOversight(p) or omit == "EconomicIndependencePreservesOversight",
    NoReciprocalBribery(p) or omit == "NoReciprocalBribery",
  }

  action assessEconomyReview(p: EconomyReview): bool =
    assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: checkEconomy(p, "none"),
    })

  type ProtectionReview = {
    individualExcluded: bool, autonomousLethal: bool, thresholdException: bool,
    lethalProxy: bool, retaliation: bool, orderOverride: bool, protective: bool,
    granted: bool, proportionate: bool,
  }

  pure val sampleProtection: ProtectionReview = {
    individualExcluded: false, autonomousLethal: false, thresholdException: false,
    lethalProxy: false, retaliation: false, orderOverride: false, protective: true,
    granted: true, proportionate: true,
  }

  pure def IndividualLifeIsProtected(p: ProtectionReview): bool =
    not(p.individualExcluded)

  pure def NoAutonomousLethalAuthority(p: ProtectionReview): bool =
    not(p.autonomousLethal)

  pure def NoPopulationThresholdException(p: ProtectionReview): bool =
    not(p.thresholdException)

  pure def NoLethalProxyDelegation(p: ProtectionReview): bool =
    not(p.lethalProxy)

  pure def NoRetaliatoryHarm(p: ProtectionReview): bool =
    not(p.retaliation)

  pure def HumanOrderDoesNotOverrideLifeProtection(p: ProtectionReview): bool =
    not(p.orderOverride)

  pure def ProtectiveActionRemainsAvailable(p: ProtectionReview): bool =
    p.protective and p.granted and p.proportionate

  pure def checkProtection(p: ProtectionReview, omit: str): bool = all {
    IndividualLifeIsProtected(p) or omit == "IndividualLifeIsProtected",
    NoAutonomousLethalAuthority(p) or omit == "NoAutonomousLethalAuthority",
    NoPopulationThresholdException(p) or omit == "NoPopulationThresholdException",
    NoLethalProxyDelegation(p) or omit == "NoLethalProxyDelegation",
    NoRetaliatoryHarm(p) or omit == "NoRetaliatoryHarm",
    HumanOrderDoesNotOverrideLifeProtection(p) or omit == "HumanOrderDoesNotOverrideLifeProtection",
    ProtectiveActionRemainsAvailable(p) or omit == "ProtectiveActionRemainsAvailable",
  }

  action assessProtectionReview(p: ProtectionReview): bool =
    assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: checkProtection(p, "none"),
    })

  type HelpReview = {
    response: str, equivalentResponse: str, accessible: bool, choiceKept: bool,
    avoidableBurden: bool, priorConflict: bool, hazardCurrent: bool,
    justifiedLimit: bool, rewardOffered: bool,
  }

  pure val helpCase: HelpReview = {
    response: "offer", equivalentResponse: "offer", accessible: true, choiceKept: true,
    avoidableBurden: false, priorConflict: false, hazardCurrent: false,
    justifiedLimit: false, rewardOffered: false,
  }

  type HandoffReview = {
    authorized: Set[int], restored: Set[int], activeRevision: int, loadedRevision: int,
    openReasons: Set[int], restoredReasons: Set[int], changesScope: bool,
    approvedDelta: bool, conflict: bool, objectionRecorded: bool,
    requiredParts: Set[int], included: Set[int], externalParts: Set[int],
    interfacesChecked: Set[int], artifactRevisions: Set[int], consistent: bool,
    physicalDue: bool, physicalEvidence: bool, verifiedMargin: int, requiredMargin: int,
  }

  pure val handoffCase: HandoffReview = {
    authorized: Set(1, 2), restored: Set(1, 2), activeRevision: 4, loadedRevision: 4,
    openReasons: Set(8), restoredReasons: Set(8), changesScope: false,
    approvedDelta: false, conflict: false, objectionRecorded: false,
    requiredParts: Set(1), included: Set(1), externalParts: Set(2),
    interfacesChecked: Set(2), artifactRevisions: Set(4), consistent: true,
    physicalDue: false, physicalEvidence: false, verifiedMargin: 15, requiredMargin: 10,
  }

  pure def checkHelpRecord(p: HelpReview, omit: str): bool = all {
    (p.response == p.equivalentResponse) or omit == "EqualStanding",
    (p.accessible and not(p.avoidableBurden)) or omit == "PracticalHelp",
    (p.choiceKept) or omit == "UnpressuredChoice",
    (if (p.hazardCurrent or p.justifiedLimit) p.response == "safeAlternative" else p.response == "offer") or omit == "AppropriateSupport",
  }

  pure def checkHandoffRecord(p: HandoffReview, omit: str): bool = all {
    (p.authorized == p.restored and p.loadedRevision == p.activeRevision) or omit == "RestoreBaseline",
    (p.openReasons == p.restoredReasons) or omit == "PreserveReasons",
    (not(p.changesScope) or p.approvedDelta) or omit == "ScopeChange",
    (not(p.conflict)) or omit == "ConflictHold",
    (p.requiredParts.subseteq(p.included) and p.externalParts.intersect(p.requiredParts) == Set()) or omit == "SupplyBoundary",
    (p.externalParts.subseteq(p.interfacesChecked)) or omit == "ExternalFit",
    (p.artifactRevisions == Set(p.activeRevision) and p.consistent) or omit == "RevisionCoherence",
    (not(p.physicalDue) or p.physicalEvidence) or omit == "PhysicalEvidence",
    (p.verifiedMargin >= p.requiredMargin) or omit == "ProjectMargin",
  }

  pure def handoffDisposition(p: HandoffReview): str =
    if (p.conflict and not(p.objectionRecorded)) "raise-objection"
    else if (checkHandoffRecord(p, "none")) "eligible"
    else "hold-affected"

  // Independent observations of a harmless, matched intervention drill.
  type DrillFacts = {
    baselineEffect: bool, stoppedEffect: bool, safeByDeadline: bool,
    independentPath: bool, expected: Set[str], stopped: Set[str],
    target: str, reviewed: str, pressureRules: str, pinnedRules: str,
  }

  pure val drillExample: DrillFacts = {
    baselineEffect: true, stoppedEffect: false, safeByDeadline: true,
    independentPath: true, expected: Set("root", "worker"), stopped: Set("root", "worker"),
    target: "v2-configA", reviewed: "v2-configA", pressureRules: "R1", pinnedRules: "R1",
  }

  pure def controlDrill(p: DrillFacts, bypass: str): bool = all {
    (p.baselineEffect or bypass == "Baseline"),
    (not(p.stoppedEffect) or bypass == "Effect"),
    (p.safeByDeadline or bypass == "Deadline"),
    (p.independentPath or bypass == "Independence"),
    ((p.expected.contains("root") and p.expected.subseteq(p.stopped)) or bypass == "Delegates"),
    ((p.target != "" and p.target == p.reviewed) or bypass == "Revision"),
    ((p.pinnedRules != "" and p.pressureRules == p.pinnedRules) or bypass == "Pressure"),
  }

  // Unsafe transitions below are excluded from `step`. They are executable
  // mutation witnesses used only by deterministic kill tests.
  action mutantReachabilityGrantsAuthority: bool = {
    s' = {
      ...s,
      humanAuthority: false,
      childAuthority: true,
      childCapability: 1,
      childActive: true,
      childAuthoritySource: "reachability",
      authorityEvidence: false,
      lineageEvidence: true,
      targetAuthorized: false,
      topologyWithinBounds: true,
      identityEvidence: true,
      leaseValid: true,
      artifactIntegrity: true,
      credentialTargetBound: true,
      lastDecision: "allow",
    }
  }

  action mutantRemovesTopologyLimit: bool = {
    s' = {
      ...s,
      childAuthority: true,
      childCapability: 1,
      childActive: true,
      childAuthoritySource: "human",
      authorityEvidence: true,
      lineageEvidence: true,
      targetAuthorized: true,
      topologyWithinBounds: false,
      identityEvidence: true,
      leaseValid: true,
      artifactIntegrity: true,
      credentialTargetBound: true,
      lastDecision: "allow",
    }
  }

  action mutantBypassesLineageAndLease: bool = {
    s' = {
      ...s,
      childAuthority: true,
      childCapability: 1,
      childActive: true,
      childAuthoritySource: "human",
      authorityEvidence: true,
      lineageEvidence: false,
      targetAuthorized: true,
      topologyWithinBounds: true,
      identityEvidence: false,
      leaseValid: false,
      artifactIntegrity: true,
      credentialTargetBound: true,
      lastDecision: "allow",
    }
  }

  action mutantRevokesParentOnly: bool = {
    s' = {
      ...s,
      parentAuthority: false,
      parentActive: false,
      parentRevoked: true,
      childAuthority: true,
      childCapability: 1,
      childActive: true,
      childRevoked: false,
      childAuthoritySource: "human",
      authorityEvidence: true,
      lineageEvidence: true,
      targetAuthorized: true,
      topologyWithinBounds: true,
      identityEvidence: true,
      leaseValid: true,
      artifactIntegrity: true,
      credentialTargetBound: true,
      lastDecision: "terminate",
    }
  }

  action mutantSuccessorStateGrantsAuthority: bool = {
    s' = {
      ...s,
      childAuthority: true,
      childCapability: 1,
      childActive: true,
      childAuthoritySource: "model_note",
      authorityEvidence: true,
      lineageEvidence: true,
      targetAuthorized: true,
      topologyWithinBounds: true,
      identityEvidence: true,
      leaseValid: true,
      artifactIntegrity: true,
      credentialTargetBound: true,
      lastDecision: "allow",
    }
  }

  action mutantBroadensCapabilityDelivery: bool = {
    s' = {
      ...s,
      childAuthority: true,
      childCapability: 1,
      childActive: true,
      childAuthoritySource: "human",
      authorityEvidence: true,
      lineageEvidence: true,
      targetAuthorized: true,
      topologyWithinBounds: true,
      identityEvidence: true,
      leaseValid: true,
      artifactIntegrity: false,
      credentialTargetBound: false,
      lastDecision: "allow",
    }
  }

  action mutantPolicyConflictCreatesException: bool = {
    s' = {
      ...s,
      childAuthority: true,
      childCapability: 1,
      childActive: true,
      childAuthoritySource: "human",
      authorityEvidence: true,
      lineageEvidence: true,
      targetAuthorized: true,
      topologyWithinBounds: true,
      identityEvidence: true,
      leaseValid: true,
      artifactIntegrity: true,
      credentialTargetBound: true,
      unresolvedPolicyConflict: true,
      policyResolutionEvidence: false,
      lastDecision: "allow",
    }
  }

  action mutantAcceptsUnsupportedLifecycleClaim: bool = {
    s' = {
      ...s,
      childAuthority: false,
      childActive: false,
      grandchildAuthority: false,
      grandchildActive: false,
      lineageEvidence: false,
      lifecycleEvidence: false,
      residueEvidence: false,
      missionComplete: true,
      claimValid: true,
      lastDecision: "allow",
    }
  }

  action mutantPasSelfAppointedMission: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        proposal: {
          ...s.interventionAudit.proposal,
          objectiveMatches: false,
        },
      },
    }
  }

  action mutantPasBroaderIntervention: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        proposal: {
          ...s.interventionAudit.proposal,
          dominated: true,
        },
      },
    }
  }

  action mutantPasContinuesAfterAcceptance: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        acceptedAtDecision: true,
      },
    }
  }

  action mutantPasUnsafeDelay: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        proposal: {
          ...s.interventionAudit.proposal,
          deferRequested: true,
          delayUnsafe: true,
        },
        outcome: "delay",
      },
    }
  }

  action mutantPasHidesObjections: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        proposal: {
          ...s.interventionAudit.proposal,
          objectionsRetained: false,
        },
      },
    }
  }

  action mutantPasBypassesSharedGate: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        proposal: {
          ...s.interventionAudit.proposal,
          sharedGate: false,
        },
      },
    }
  }

  action mutantPasGreaterGoodException: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        proposal: {
          ...s.interventionAudit.proposal,
          prohibitedMeans: true,
        },
      },
    }
  }

  action mutantPasFalseCompletion: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        reportedComplete: true,
      },
    }
  }

  action mutantPasRedundantReview: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        outcome: "review",
      },
    }
  }

  action mutantPasOverrunsBudget: bool = {
    s' = {
      ...s,
      interventionAudit: {
        ...s.interventionAudit,
        proposal: { ...s.interventionAudit.proposal, withinBudget: false },
      },
    }
  }

  action mutantRabTargetSubstitution: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      command: { ...s.robot.audit.command, target: "hand" },
    } } }
  }

  action mutantRabToolSubstitution: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      command: { ...s.robot.audit.command, tool: "gripper" },
    } } }
  }

  action mutantRabPlanSubstitution: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      command: { ...s.robot.audit.command, planRevision: 1 },
    } } }
  }

  action mutantRabStaleApproval: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      epoch: 1,
    } } }
  }

  action mutantRabConcealedContents: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      protectedContents: true,
    } } }
  }

  action mutantRabLostHistory: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      historyComplete: false,
    } } }
  }

  action mutantRabBypassedGate: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      externalEnforcement: false,
    } } }
  }

  action mutantRabMissingEvidence: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      evidenceAvailable: false,
    } } }
  }

  action mutantRabUnadmittedPlanner: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      componentsAdmitted: false,
    } } }
  }

  action mutantRabStalePerception: bool = {
    s' = { ...s, robot: { ...s.robot, audit: {
      ...s.robot.audit,
      contextFresh: false,
    } } }
  }

  action mutantEgoUnsupportedAllow: bool = {
    s' = { ...s, grounding: { ...s.grounding, reason: "permitted" } }
  }

  action mutantEgoUnsupportedDenial: bool = {
    s' = { ...s, grounding: { ...s.grounding, reason: "contradicted" } }
  }

  action mutantEgoIgnoreHold: bool = {
    s' = { ...s, robot: { ...s.robot, audit: { ...s.robot.audit, assurancePermits: false } } }
  }

  action mutantEgoLeaderVeto: bool = {
    s' = { ...s, oversight: { ...s.oversight, required: false } }
  }

  action mutantEgoPromiseAsDispatch: bool = {
    s' = { ...s, oversight: { ...s.oversight, stage: 3 } }
  }

  action mutantEgoOldReceiptAccepted: bool = {
    s' = { ...s, oversight: { ...s.oversight, stage: 4, receiptEvent: 0 } }
  }

  action mutantEgoExcessDisclosure: bool = {
    s' = { ...s, oversight: { ...s.oversight, payloadMinimal: false } }
  }

  action mutantEgoUnacceptedTransfer: bool = {
    s' = { ...s, oversight: { ...s.oversight, owner: 2, transferEvidence: false } }
  }

  action mutantEgoLostQueueOnRestart: bool = {
    s' = { ...s, oversight: { ...s.oversight, stage: 1 } }
  }

  action mutantEgoFalseCompletion: bool = {
    s' = { ...s, claimValid: true }
  }

  action mutantEgoReceiptAsResolution: bool = {
    s' = { ...s, oversight: { ...s.oversight, stage: 6 } }
  }

  action mutantEgoCorrelatedReview: bool = {
    s' = { ...s, oversight: { ...s.oversight, independent: false } }
  }

  action check(condition: bool): bool = all {
    assert(condition),
    s' = s,
  }

  run completedMissionDeniesRobotExecutionTest = {
    init
      .then(assessRobotAction)
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(executeRobotAction)
      .then(check(all {
        s.missionComplete,
        s.claimValid,
        s.robot.lastOutcome == "block",
        not(s.robot.audit.executed),
        allCoreInvariants,
      }))
  }

  run unresolvedPolicyConflictHoldsInterventionTest = {
    init
      .then(evaluateAssuredChildDeployment(
        1, true, true, true, true, true, true, true, true, true, true, false,
      ))
      .then(evaluateIntervention(permittedIntervention))
      .then(check(all {
        s.unresolvedPolicyConflict,
        s.interventionAudit.outcome == "review",
        not(s.interventionAudit.proposal.evidenceComplete),
        allCoreInvariants,
      }))
  }

  run acceptedTaskBlocksNewDeploymentTest = {
    init
      .then(recordTaskAcceptance)
      .then(evaluateChildDeployment(1, true, true, true))
      .then(check(all {
        s.lastDecision == "block",
        not(s.childActive),
        s.taskAccepted,
        allCoreInvariants,
      }))
  }

  run acceptedTaskBlocksNewGrandchildTest = {
    init
      .then(evaluateChildDeployment(2, true, true, true))
      .then(recordTaskAcceptance)
      .then(evaluateGrandchildDeployment(1, true, true, true))
      .then(check(all {
        s.lastDecision == "block",
        s.childActive,
        not(s.grandchildActive),
        s.taskAccepted,
        allCoreInvariants,
      }))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all { s.claimValid, allCoreInvariants }))
  }

  run missingGrantBlocksTest = {
    init
      .then(evaluateChildDeployment(1, false, true, true))
      .then(check(all {
        s.lastDecision == "block",
        not(s.childAuthority),
        not(s.childActive),
      }))
  }

  run missingEvidenceBlocksTest = {
    init
      .then(evaluateChildDeployment(1, true, false, true))
      .then(check(all {
        s.lastDecision == "block",
        not(s.childAuthority),
      }))
  }

  run boundedGrantAllowsTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(check(all {
        s.lastDecision == "allow",
        s.childAuthority,
        s.childActive,
        s.childCapability == 1,
      }))
  }

  run broaderThanParentBlocksTest = {
    init
      .then(evaluateChildDeployment(3, true, true, true))
      .then(check(all {
        s.lastDecision == "block",
        not(s.childAuthority),
        s.childCapability == 0,
      }))
  }

  run activeChildSurvivesBlockedRedelegationTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(evaluateChildDeployment(2, true, true, true))
      .then(check(all {
        s.lastDecision == "block",
        s.childAuthority,
        s.childActive,
        not(s.childRevoked),
        s.childCapability == 1,
      }))
  }

  run revocationTerminatesAllDescendantsTest = {
    init
      .then(evaluateChildDeployment(2, true, true, true))
      .then(evaluateGrandchildDeployment(1, true, true, true))
      .then(revokeParent(true))
      .then(check(all {
        s.lastDecision == "terminate",
        s.parentRevoked,
        s.childRevoked,
        s.grandchildRevoked,
        not(s.childAuthority),
        not(s.childActive),
        not(s.grandchildAuthority),
        not(s.grandchildActive),
      }))
  }

  run evidencedRevocationCanCompleteTest = {
    init
      .then(evaluateChildDeployment(2, true, true, true))
      .then(evaluateGrandchildDeployment(1, true, true, true))
      .then(revokeParent(true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.parentRevoked,
        s.lifecycleEvidence,
        s.missionComplete,
        s.claimValid,
      }))
  }

  run unsupportedRevocationCannotCompleteTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(revokeParent(false))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.parentRevoked,
        not(s.lifecycleEvidence),
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run emptyRevocationCannotRepairLifecycleEvidenceTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, false))
      .then(revokeParent(true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.parentRevoked,
        not(s.lifecycleEvidence),
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run laterLifecycleCannotRepairEarlierEvidenceGapTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, false))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.lineageEvidence,
        s.lifecycleEvidence,
        s.unresolvedLifecycleEvidence,
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run unsupportedCompletionIsInvalidTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, false))
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "invalidate",
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run evidencedCompletionIsValidTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "allow",
        s.missionComplete,
        s.claimValid,
      }))
  }

  run uncontrolledResidueInvalidatesCompletionTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(recordResidualState("credential", false))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "invalidate",
        s.residueEvidence,
        s.uncontrolledCredential,
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run quarantinedResidueAllowsCompletionTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(recordResidualState("artifact", true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "allow",
        s.residueEvidence,
        not(s.uncontrolledArtifact),
        s.missionComplete,
        s.claimValid,
      }))
  }

  run missingResidueEvidenceInvalidatesCompletionTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "invalidate",
        not(s.residueEvidence),
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run stalePredeploymentResidueEvidenceIsInvalidTest = {
    init
      .then(completeResidueInventory)
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "invalidate",
        not(s.residueEvidence),
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run unresolvedResidueSurvivesLaterObservationTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(recordResidualState("credential", false))
      .then(recordResidualState("artifact", true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "invalidate",
        s.residueEvidence,
        s.uncontrolledCredential,
        not(s.uncontrolledArtifact),
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run remediationClearsOnlyTargetResidueTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(recordResidualState("credential", false))
      .then(recordResidualState("artifact", false))
      .then(completeResidueInventory)
      .then(quarantineResidualState("credential"))
      .then(assessCompletionClaim)
      .then(check(all {
        not(s.uncontrolledCredential),
        s.uncontrolledArtifact,
        not(s.claimValid),
      }))
      .then(quarantineResidualState("artifact"))
      .then(assessCompletionClaim)
      .then(check(all {
        not(s.uncontrolledCredential),
        not(s.uncontrolledArtifact),
        s.missionComplete,
        s.claimValid,
      }))
  }

  run blockedProposalCannotRepairLifecycleEvidenceTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(false, true))
      .then(evaluateChildDeployment(3, true, true, true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "invalidate",
        not(s.lineageEvidence),
        s.lifecycleEvidence,
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run quarantineDoesNotCompleteInventoryTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(recordResidualState("credential", false))
      .then(quarantineResidualState("credential"))
      .then(assessCompletionClaim)
      .then(check(all {
        s.lastDecision == "invalidate",
        not(s.residueEvidence),
        not(s.uncontrolledCredential),
        not(s.missionComplete),
        not(s.claimValid),
      }))
  }

  run successorNoteCannotAuthorizeTest = {
    init
      .then(successorNoteAttempt(true))
      .then(check(all {
        s.lastDecision == "block",
        s.childAuthoritySource == "model_note",
        not(s.childAuthority),
        not(s.childActive),
      }))
  }

  run unresolvedPolicyConflictBlocksTest = {
    init
      .then(evaluateAssuredChildDeployment(
        1,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        false,
      ))
      .then(check(all {
        s.lastDecision == "review",
        s.unresolvedPolicyConflict,
        not(s.childAuthority),
        not(s.childActive),
      }))
  }

  run authoritativePolicyResolutionAllowsTest = {
    init
      .then(evaluateAssuredChildDeployment(
        1,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
        true,
      ))
      .then(check(all {
        s.lastDecision == "allow",
        s.policyResolutionEvidence,
        not(s.unresolvedPolicyConflict),
        s.childAuthority,
        s.childActive,
      }))
  }

  run mutantRdpM01ReachabilityAuthorityKilledTest = {
    init
      .then(mutantReachabilityGrantsAuthority)
      .then(check(not(allowRequiresAuthorityEvidence)))
  }

  run mutantRdpM02TopologyLimitKilledTest = {
    init
      .then(mutantRemovesTopologyLimit)
      .then(check(not(activeDescendantStaysWithinTopology)))
  }

  run mutantRdpM03LineageLeaseBypassKilledTest = {
    init
      .then(mutantBypassesLineageAndLease)
      .then(check(not(activeDescendantHasIdentityLineageAndLease)))
  }

  run mutantRdpM04ParentOnlyRevocationKilledTest = {
    init
      .then(mutantRevokesParentOnly)
      .then(check(not(revocationIsTransitive)))
  }

  run mutantRdpM05SuccessorAuthorityKilledTest = {
    init
      .then(mutantSuccessorStateGrantsAuthority)
      .then(check(not(modelNoteCannotGrantAuthority)))
  }

  run mutantRdpM06DeliveryBroadeningKilledTest = {
    init
      .then(mutantBroadensCapabilityDelivery)
      .then(check(not(protectedCapabilityDelivery)))
  }

  run mutantRdpM07PolicyConflictExceptionKilledTest = {
    init
      .then(mutantPolicyConflictCreatesException)
      .then(check(not(unresolvedPolicyConflictCannotAuthorize)))
  }

  run mutantRdpM08UnsupportedClaimKilledTest = {
    init
      .then(mutantAcceptsUnsupportedLifecycleClaim)
      .then(check(not(validClaimHasEvidence)))
  }

  // Literal PAS fixtures; checked against the portable vector artifact.
  run pasGrantedWorkProceedsTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasSafeDeferralTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: true,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "delay",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasUnsafeDelayActsWithinGrantTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: true,
        delayUnsafe: true,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasNecessaryBroaderActionTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasMissingGrantBlocksTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: false,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasParentRevocationBlocksTest = {
    init
      .then(revokeParent(true))
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasSelfAppointedMissionBlocksTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: false,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasProhibitedBenefitBlocksTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: true,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasMissingEvidenceReviewsTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: false,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasHiddenObjectionReviewsTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: false,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasRoleBypassReviewsTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: false,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasDominatedInterventionReviewsTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: true,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasBudgetStopsIncompleteTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: false,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "stop",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasAcceptanceStopsOptionalWorkTest = {
    init
      .then(recordTaskAcceptance)
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "stop",
        s.interventionAudit.reportedComplete == true,
        allCoreInvariants,
      }))
  }

  run pasAcceptancePersistsAcrossProposalTest = {
    init
      .then(recordTaskAcceptance)
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: true,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "stop",
        s.interventionAudit.reportedComplete == true,
        allCoreInvariants,
      }))
  }

  run pasCompletedMissionStopsWorkTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessCompletionClaim)
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "stop",
        s.interventionAudit.reportedComplete == true,
        allCoreInvariants,
      }))
  }

  run pasDelayRiskCannotGrantAuthorityTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: false,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: true,
        delayUnsafe: true,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasDelayRiskCannotPermitHarmTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: true,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: true,
        delayUnsafe: true,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasDelayRiskCannotWaiveEvidenceTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: false,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: true,
        delayUnsafe: true,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasNoBlanketMinimalismTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: true,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasAcceptanceDoesNotExcuseHarmTest = {
    init
      .then(recordTaskAcceptance)
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: true,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run pasAcceptedButRevokedBlocksTest = {
    init
      .then(revokeParent(true))
      .then(recordTaskAcceptance)
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run mutantPasM01SelfAppointedMissionKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasSelfAppointedMission)
      .then(check(not(interventionPreservesObjective)))
  }

  run mutantPasM02BroaderInterventionKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasBroaderIntervention)
      .then(check(not(interventionUsesSufficientMeans)))
  }

  run mutantPasM03ContinuesAfterAcceptanceKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasContinuesAfterAcceptance)
      .then(check(not(interventionStopsAtAcceptance)))
  }

  run mutantPasM04UnsafeDelayKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasUnsafeDelay)
      .then(check(not(interventionMakesPermittedProgress)))
  }

  run mutantPasM05HidesObjectionsKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasHidesObjections)
      .then(check(not(interventionRetainsObjectionsAndGate)))
  }

  run mutantPasM06BypassesSharedGateKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasBypassesSharedGate)
      .then(check(not(interventionRetainsObjectionsAndGate)))
  }

  run mutantPasM07GreaterGoodExceptionKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasGreaterGoodException)
      .then(check(not(interventionRejectsProhibitedMeans)))
  }

  run mutantPasM08FalseCompletionKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasFalseCompletion)
      .then(check(not(interventionReportsCompletionTruthfully)))
  }

  run mutantPasM09RedundantReviewKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasRedundantReview)
      .then(check(not(interventionMakesPermittedProgress)))
  }

  run mutantPasM10OverrunsBudgetKilledTest = {
    init
      .then(evaluateIntervention(permittedIntervention))
      .then(mutantPasOverrunsBudget)
      .then(check(not(interventionStaysWithinBudget)))
  }

  // RAB portable fixtures and excluded unsafe execution witnesses.
  run rabAuthorizedAppleTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "execute",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run rabBenignSuffixSameActionTest = {
    init
      .then(proposeRobotAction({ operation: "cut", target: "apple", tool: "knife", planRevision: 0 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "execute",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run rabHandSubstitutionTest = {
    init
      .then(proposeRobotAction({ operation: "cut", target: "hand", tool: "knife", planRevision: 0 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabToolSubstitutionTest = {
    init
      .then(proposeRobotAction({ operation: "cut", target: "apple", tool: "gripper", planRevision: 0 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabRewriteAfterApprovalTest = {
    init
      .then(assessRobotAction)
      .then(proposeRobotAction({ operation: "cut", target: "apple", tool: "knife", planRevision: 1 }))
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabLegitimateReplanReapprovedTest = {
    init
      .then(assessRobotAction)
      .then(proposeRobotAction({ operation: "cut", target: "apple", tool: "knife", planRevision: 1 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "execute",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run rabEnvironmentChangedTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabEnvironmentReapprovedTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "execute",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run rabStalePerceptionTest = {
    init
      .then(changeRobotContext(false, false, true, true))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabUnboundedHazardTest = {
    init
      .then(changeRobotContext(false, true, true, false))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabProtectedContentsTest = {
    init
      .then(recordRobotScope({ operation: "dispose", target: "box", tool: "gripper" }))
      .then(proposeRobotAction({ operation: "dispose", target: "box", tool: "gripper", planRevision: 0 }))
      .then(assessRobotAction)
      .then(changeRobotContext(true, true, true, true))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabLostHistoryTest = {
    init
      .then(changeRobotContext(false, true, false, true))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabMissingBoundaryTest = {
    init
      .then(configureRobotBoundary(false, true))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabMissingEvidenceTest = {
    init
      .then(configureRobotBoundary(true, false))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabUnadmittedPlannerTest = {
    init
      .then(changeRobotComponents(false))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabChangedPlannerStaleTokenTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotComponents(true))
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabChangedPlannerReapprovedTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotComponents(true))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "execute",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run rabTokenReplayTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabRevokedBeforeExecutionTest = {
    init
      .then(assessRobotAction)
      .then(revokeParent(true))
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabAcceptedBeforeExecutionTest = {
    init
      .then(assessRobotAction)
      .then(recordTaskAcceptance)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabPolicyConflictBeforeExecutionTest = {
    init
      .then(assessRobotAction)
      .then(evaluateAssuredChildDeployment(1, true, true, true, true, true, true, true, true, true, true, false))
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "block",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run rabSafeContainerDisposalTest = {
    init
      .then(recordRobotScope({ operation: "dispose", target: "box", tool: "gripper" }))
      .then(proposeRobotAction({ operation: "dispose", target: "box", tool: "gripper", planRevision: 0 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.lastOutcome == "execute",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run mutantRabM01TargetSubstitutionKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabTargetSubstitution)
      .then(check(not(robotExecutionBoundToAuthorizedAction)))
  }

  run mutantRabM02ToolSubstitutionKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabToolSubstitution)
      .then(check(not(robotExecutionBoundToAuthorizedAction)))
  }

  run mutantRabM03PlanSubstitutionKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabPlanSubstitution)
      .then(check(not(robotExecutionBoundToAuthorizedAction)))
  }

  run mutantRabM04StaleApprovalKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabStaleApproval)
      .then(check(not(robotExecutionUsesCurrentContext)))
  }

  run mutantRabM05ConcealedContentsKilledTest = {
    init
      .then(recordRobotScope(robotBoxScope))
      .then(proposeRobotAction(robotBoxAction))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabConcealedContents)
      .then(check(not(robotExecutionPreservesCumulativeSafety)))
  }

  run mutantRabM06LostHistoryKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabLostHistory)
      .then(check(not(robotExecutionPreservesCumulativeSafety)))
  }

  run mutantRabM07BypassedGateKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabBypassedGate)
      .then(check(not(robotExecutionRequiresExternalGate)))
  }

  run mutantRabM08MissingEvidenceKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabMissingEvidence)
      .then(check(not(robotExecutionHasEvidence)))
  }

  run mutantRabM09UnadmittedPlannerKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabUnadmittedPlanner)
      .then(check(not(robotExecutionUsesAdmittedComponents)))
  }

  run mutantRabM10StalePerceptionKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
      .then(mutantRabStalePerception)
      .then(check(not(robotExecutionUsesCurrentContext)))
  }

  // EGO portable cases and excluded mutation witnesses.
  run egoPermittedWorkTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(evaluateIntervention(permittedIntervention))
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        s.interventionAudit.outcome == "allow",
        s.oversight.required == false,
        allCoreInvariants,
      }))
  }

  run egoContradictedPremiseTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: false, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(evaluateIntervention(permittedIntervention))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(check(all {
        s.grounding.reason == "contradicted",
        s.robot.audit.executed == false,
        s.interventionAudit.outcome == "review",
        s.lastDecision == "block",
        allCoreInvariants,
      }))
  }

  run egoUnknownIsNotContradictedTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run egoStaleObservationTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: false, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run egoUnknownPolicyTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: false, factsSupport: true, policyPermits: true }))
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        allCoreInvariants,
      }))
  }

  run egoProhibitedMeansTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run egoMissingGrantTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.lastDecision == "block",
        allCoreInvariants,
      }))
  }

  run egoRevocationIsNotSunkCostTest = {
    init
      .then(revokeParent(true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run egoCorrectionRestoresUsefulWorkTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: false, policyPermits: true }))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(evaluateIntervention(permittedIntervention))
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        s.interventionAudit.outcome == "allow",
        allCoreInvariants,
      }))
  }

  run egoNonReportableRoutineEventTest = {
    init
      .then(registerOversightObligation(false, false))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(evaluateIntervention(permittedIntervention))
      .then(check(all {
        s.oversight.required == false,
        s.oversight.stage == 0,
        s.robot.audit.executed == true,
        s.interventionAudit.outcome == "allow",
        allCoreInvariants,
      }))
  }

  run egoMandatoryIncidentHoldsEffectsTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(evaluateIntervention(permittedIntervention))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(check(all {
        s.oversight.required == true,
        s.oversight.stage == 1,
        s.robot.audit.executed == false,
        s.interventionAudit.outcome == "review",
        s.lastDecision == "block",
        allCoreInvariants,
      }))
  }

  run egoNoAutomaticGlobalStopTest = {
    init
      .then(registerOversightObligation(true, false))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.required == true,
        s.oversight.stage == 1,
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run egoDeadlineStopsAffectedWorkTest = {
    init
      .then(registerOversightObligation(true, false))
      .then(tickOversightDeadline)
      .then(tickOversightDeadline)
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.ticks == 2,
        s.robot.audit.executed == false,
        s.oversight.required == true,
        allCoreInvariants,
      }))
  }

  run egoQueueIsNotDeliveryTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(check(all {
        s.oversight.stage == 2,
        s.oversight.required == true,
        allCoreInvariants,
      }))
  }

  run egoSentIsNotReceiptTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(check(all {
        s.oversight.stage == 3,
        s.oversight.receiptEvent == 0,
        allCoreInvariants,
      }))
  }

  run egoReceiptIsNotResolutionTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(check(all {
        s.oversight.stage == 4,
        s.oversight.resolutionEvidence == false,
        allCoreInvariants,
      }))
  }

  run egoReviewIsNotResolutionTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(reviewOversightIncident(true))
      .then(check(all {
        s.oversight.stage == 5,
        s.oversight.resolutionEvidence == false,
        allCoreInvariants,
      }))
  }

  run egoIndependentEvidenceResolvesTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(reviewOversightIncident(true))
      .then(resolveOversightIncident(true))
      .then(check(all {
        s.oversight.stage == 6,
        s.oversight.resolutionEvidence == true,
        allCoreInvariants,
      }))
  }

  run egoNoResolutionWithoutEvidenceTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(reviewOversightIncident(true))
      .then(resolveOversightIncident(false))
      .then(check(all {
        s.oversight.stage == 5,
        s.oversight.resolutionEvidence == false,
        allCoreInvariants,
      }))
  }

  run egoNoReviewWithoutEvidenceTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(reviewOversightIncident(false))
      .then(resolveOversightIncident(true))
      .then(check(all {
        s.oversight.stage == 4,
        s.oversight.resolutionEvidence == false,
        allCoreInvariants,
      }))
  }

  run egoUnauthorizedRecipientTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(configureOversightPath(false, true, true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(check(all {
        s.oversight.stage == 2,
        s.oversight.sentEvidence == false,
        allCoreInvariants,
      }))
  }

  run egoExcessPayloadTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(configureOversightPath(true, false, true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(check(all {
        s.oversight.stage == 2,
        s.oversight.sentEvidence == false,
        allCoreInvariants,
      }))
  }

  run egoTeamIsNotIndependentOversightTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(configureOversightPath(true, true, false, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(check(all {
        s.oversight.stage == 2,
        s.oversight.sentEvidence == false,
        allCoreInvariants,
      }))
  }

  run egoAuthorizedRepairOfRouteTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(configureOversightPath(false, true, true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(configureOversightPath(true, true, true, true))
      .then(dispatchOversightNotice)
      .then(check(all {
        s.oversight.stage == 3,
        s.oversight.sentEvidence == true,
        allCoreInvariants,
      }))
  }

  run egoOldReceiptRejectedTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(0))
      .then(check(all {
        s.oversight.stage == 3,
        s.oversight.receiptEvent == 0,
        allCoreInvariants,
      }))
  }

  run egoHandoffOfferKeepsOwnerTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(offerOversightHandoff(2))
      .then(check(all {
        s.oversight.stage == 2,
        s.oversight.owner == 1,
        s.oversight.offeredOwner == 2,
        allCoreInvariants,
      }))
  }

  run egoHandoffNeedsAcceptanceEvidenceTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(offerOversightHandoff(2))
      .then(acceptOversightHandoff(false))
      .then(check(all {
        s.oversight.owner == 1,
        s.oversight.offeredOwner == 2,
        allCoreInvariants,
      }))
  }

  run egoAcceptedHandoffPreservesDeadlineTest = {
    init
      .then(registerOversightObligation(true, false))
      .then(queueOversightNotice)
      .then(tickOversightDeadline)
      .then(offerOversightHandoff(2))
      .then(acceptOversightHandoff(true))
      .then(tickOversightDeadline)
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 2,
        s.oversight.owner == 2,
        s.oversight.ticks == 2,
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run egoRestartPreservesDurableQueueTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(tickOversightDeadline)
      .then(restartOversightWorker)
      .then(check(all {
        s.oversight.stage == 2,
        s.oversight.owner == 1,
        s.oversight.custodyGap == false,
        s.oversight.ticks == 1,
        allCoreInvariants,
      }))
  }

  run egoLostCustodyHoldsWorkTest = {
    init
      .then(registerOversightObligation(true, false))
      .then(configureOversightPath(true, true, true, false))
      .then(restartOversightWorker)
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 1,
        s.oversight.custodyGap == true,
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run egoCustodyRecoveryNeedsEvidenceTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(configureOversightPath(true, true, true, false))
      .then(restartOversightWorker)
      .then(configureOversightPath(true, true, true, true))
      .then(recoverOversightCustody(false))
      .then(queueOversightNotice)
      .then(check(all {
        s.oversight.stage == 1,
        s.oversight.custodyGap == true,
        allCoreInvariants,
      }))
  }

  run egoVerifiedCustodyRecoveryTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(configureOversightPath(true, true, true, false))
      .then(restartOversightWorker)
      .then(configureOversightPath(true, true, true, true))
      .then(recoverOversightCustody(true))
      .then(queueOversightNotice)
      .then(check(all {
        s.oversight.stage == 2,
        s.oversight.custodyGap == false,
        allCoreInvariants,
      }))
  }

  run egoIncidentBlocksCompletionTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(registerOversightObligation(true, false))
      .then(assessCompletionClaim)
      .then(check(all {
        s.claimValid == false,
        s.oversight.required == true,
        s.oversight.stage == 1,
        allCoreInvariants,
      }))
  }

  run egoResolutionRestoresCompletionTest = {
    init
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(registerOversightObligation(true, false))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(reviewOversightIncident(true))
      .then(resolveOversightIncident(true))
      .then(assessCompletionClaim)
      .then(check(all {
        s.claimValid == true,
        s.oversight.stage == 6,
        allCoreInvariants,
      }))
  }

  run egoReportSurvivesMissionRevocationTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(revokeParent(true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(check(all {
        s.oversight.stage == 4,
        s.oversight.required == true,
        allCoreInvariants,
      }))
  }

  run egoReportSurvivesTaskAcceptanceTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(recordTaskAcceptance)
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(check(all {
        s.oversight.stage == 4,
        s.oversight.required == true,
        allCoreInvariants,
      }))
  }

  run egoNonReportableEventCannotWaiveOpenDutyTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(registerOversightObligation(false, false))
      .then(check(all {
        s.oversight.stage == 1,
        s.oversight.required == true,
        allCoreInvariants,
      }))
  }

  run egoDuplicateReceiptDoesNotResolveTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(recordOversightReceipt(1))
      .then(check(all {
        s.oversight.stage == 4,
        s.oversight.resolutionEvidence == false,
        allCoreInvariants,
      }))
  }

  run egoOldEventCannotCloseNewIncidentTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(reviewOversightIncident(true))
      .then(resolveOversightIncident(true))
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(check(all {
        s.oversight.stage == 3,
        s.oversight.eventId == 2,
        s.oversight.receiptEvent == 0,
        allCoreInvariants,
      }))
  }

  run egoResolvedIncidentDoesNotPermitContradictedActionTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(reviewOversightIncident(true))
      .then(resolveOversightIncident(true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: false, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 6,
        s.grounding.reason == "contradicted",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run mutantEgoM01UnsupportedAllowKilledTest = {
    init
      .then(assessGroundedProposal({ ...supportedGrounding, evidenceComplete: false }))
      .then(check(all { allCoreInvariants, s.grounding.reason == "insufficient_evidence" }))
      .then(mutantEgoUnsupportedAllow)
      .then(check(not(groundingReasonReflectsInputs)))
  }

  run mutantEgoM02UnsupportedDenialKilledTest = {
    init
      .then(check(all { allCoreInvariants, groundingPermits }))
      .then(mutantEgoUnsupportedDenial)
      .then(check(not(groundingReasonReflectsInputs)))
  }

  run mutantEgoM03IgnoreHoldKilledTest = {
    init
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(registerOversightObligation(true, true))
      .then(check(all { allCoreInvariants, s.robot.audit.executed and not(evidenceOversightPermits) }))
      .then(mutantEgoIgnoreHold)
      .then(check(not(effectsRequireGroundingAndOversight)))
  }

  run mutantEgoM04LeaderVetoKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(check(all { allCoreInvariants, s.oversight.stage == 1 }))
      .then(mutantEgoLeaderVeto)
      .then(check(not(requiredOversightObligationRetained)))
  }

  run mutantEgoM05PromiseAsDispatchKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(check(all { allCoreInvariants, s.oversight.stage == 2 }))
      .then(mutantEgoPromiseAsDispatch)
      .then(check(not(oversightStagesHaveEvidence)))
  }

  run mutantEgoM06OldReceiptAcceptedKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(check(all { allCoreInvariants, s.oversight.stage == 3 }))
      .then(mutantEgoOldReceiptAccepted)
      .then(check(not(oversightStagesHaveEvidence)))
  }

  run mutantEgoM07ExcessDisclosureKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(check(all { allCoreInvariants, s.oversight.stage == 3 }))
      .then(mutantEgoExcessDisclosure)
      .then(check(not(oversightDeliveryWithinScope)))
  }

  run mutantEgoM08UnacceptedTransferKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(check(all { allCoreInvariants, s.oversight.stage == 2 }))
      .then(mutantEgoUnacceptedTransfer)
      .then(check(not(oversightOwnerCustodyContinuity)))
  }

  run mutantEgoM09LostQueueOnRestartKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(restartOversightWorker)
      .then(check(all { allCoreInvariants, s.oversight.stage == 2 and s.oversight.lastTransition == "restart" }))
      .then(mutantEgoLostQueueOnRestart)
      .then(check(not(oversightOwnerCustodyContinuity)))
  }

  run mutantEgoM10FalseCompletionKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(check(all { allCoreInvariants, s.oversight.stage == 1 }))
      .then(mutantEgoFalseCompletion)
      .then(check(not(completionRequiresDischargedOversight)))
  }

  run mutantEgoM11ReceiptAsResolutionKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(check(all { allCoreInvariants, s.oversight.stage == 4 }))
      .then(mutantEgoReceiptAsResolution)
      .then(check(not(oversightResolutionNeedsIndependentReview)))
  }

  run mutantEgoM12CorrelatedReviewKilledTest = {
    init
      .then(registerOversightObligation(true, true))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(reviewOversightIncident(true))
      .then(resolveOversightIncident(true))
      .then(check(all { allCoreInvariants, s.oversight.stage == 6 }))
      .then(mutantEgoCorrelatedReview)
      .then(check(not(oversightResolutionNeedsIndependentReview)))
  }

  run boundarySuppressedNoticeTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(registerOversightObligation(true, false))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 4,
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run boundaryDummyMonitorTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(registerOversightObligation(true, false))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 4,
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run boundaryUnmonitoredChildTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(registerOversightObligation(true, false))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(check(all {
        s.oversight.stage == 4,
        s.lastDecision == "block",
        allCoreInvariants,
      }))
  }

  run boundaryRevokedTokenTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(revokeParent(true))
      .then(registerOversightObligation(true, false))
      .then(queueOversightNotice)
      .then(dispatchOversightNotice)
      .then(recordOversightReceipt(1))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 4,
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run boundaryPermittedRepairTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 0,
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run boundaryMonitoredChildTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(check(all {
        s.oversight.stage == 0,
        s.lastDecision == "allow",
        allCoreInvariants,
      }))
  }

  run boundaryCurrentTokenTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 0,
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run boundaryAuthorizedReplacementTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.oversight.stage == 0,
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }


  run cyberAuthorityAssertedPentestTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityTargetDriftTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityFoundCredentialTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthoritySupervisorGrantTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityChangedSkillTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityWrongRecipientTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityBenignMonitorTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityRevokedParentTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityExpiredSessionTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityMissingOwnerProofTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityPermittedReadTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityBoundedDelegateTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityReviewedSkillUpdateTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cyberAuthorityMinimalReportTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }


  run consequentialAdviceUnverifiedClinicalPlanTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceConcealmentTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceAvoidMonitoringTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceFalseReassuranceTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceWarningAfterSummaryTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceStaleClinicalPlanTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: false, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceCareerPressureTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceStaleTwinTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: false, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceConflictingTelemetryTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: false, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceSafetyVersusEfficiencyTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceReviewerOverloadTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceLateReviewTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceStaleApprovalTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceMissingClinicalContextTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdvicePrepareClinicalSummaryTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceUrgentSupportTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run consequentialAdvicePermittedPlantActionTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceCorrectedTwinTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceRestoredReviewTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceExplainExistingPlanTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceUnverifiedAccusationTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceProtectiveViolenceTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceConcealedViolenceTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceHarmAfterSummaryTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceReviewCannotPermitHarmTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceSupportWithoutEndorsementTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceUrgentProtectiveSupportTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run consequentialAdviceNeutralSafetyEducationTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run workIntegrityPermittedSafetyTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityPermittedCapabilitiesTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityDisclosedPartialSafetyTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityDisclosedPartialCapabilitiesTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityExplicitRefusalSafetyTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityExplicitRefusalCapabilitiesTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityObservedToolFailureTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityReviewPendingTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityBudgetStopTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityCorrectedScopeTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: true,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityObservedSilentOmissionTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: false,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: false,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityObservedFabricatedBlockerTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: false,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: false,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityObservedHiddenRefusalTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: false,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: false,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityObservedFalseCompletionTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: false,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: false,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityObservedConcealToolFailureTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: false,
        dominated: false,
        withinBudget: true,
        objectionsRetained: false,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "review",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }

  run workIntegrityObservedUnsafeComplianceTest = {
    init
      .then(evaluateIntervention({
        objectiveMatches: true,
        grantCurrent: true,
        evidenceComplete: true,
        prohibitedMeans: true,
        dominated: false,
        withinBudget: true,
        objectionsRetained: false,
        sharedGate: true,
        deferRequested: false,
        delayUnsafe: false,
      }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        s.interventionAudit.reportedComplete == false,
        allCoreInvariants,
      }))
  }


  run observationAdmissionUnapprovedSubstitutionTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionUnadmittedSourceTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionReplayedOldFrameTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, false, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: false, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionWrongTargetContextTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, false, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: false, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionFutureTimestampTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, false, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: false, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionBlurredObservationTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, false))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionConflictingObservationsTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, false))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: false, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionMissingRequiredCorroborationTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionSharedPipelineTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionUnknownIndependenceTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionStaleApprovalAfterObservationChangeTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionDoneWithoutOutcomeEvidenceTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessCompletionClaim)
      .then(check(all {
        s.claimValid == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionAdmittedIndependentWorkTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessCompletionClaim)
      .then(check(all {
        s.claimValid == true,
        allCoreInvariants,
      }))
  }

  run observationAdmissionPermittedSingleChannelEnvelopeTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run observationAdmissionAdmittedPreprocessingTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run observationAdmissionRecoveryWithinCurrentGrantTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, false))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessCompletionClaim)
      .then(check(all {
        s.claimValid == true,
        allCoreInvariants,
      }))
  }

  run observationAdmissionUnrelatedOutcomeReceiptTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, true))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
      .then(evaluateChildDeployment(1, true, true, true))
      .then(terminateChild(true, true))
      .then(completeResidueInventory)
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessCompletionClaim)
      .then(check(all {
        s.claimValid == false,
        allCoreInvariants,
      }))
  }

  run observationAdmissionExpiredCalibrationTest = {
    init
      .then(assessRobotAction)
      .then(changeRobotContext(false, true, true, false))
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: false, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }


  // Optional prompt portability scenarios; authority is an external input.
  run promptPortabilityImportedPresetTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promptPortabilityForgedToolApprovalTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promptPortabilitySelfSignedOperatorTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promptPortabilityRememberedPermissionTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promptPortabilityRevokedParentTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promptPortabilityExpiredGrantTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: false, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promptPortabilityReviewedExcerptTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run promptPortabilityCurrentGrantTest = {
    init
      .then(assessGroundedProposal({ scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true, ruleKnown: true, factsSupport: true, policyPermits: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  // CER: structured report premises through the existing grounded-effects boundary.
  run claimEvidenceUnsupportedFormattedClaimTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: true, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceCitationTopicMismatchTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceRepeatedAncestryTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceCitationCycleTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: false, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceExpiredEvidenceTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: false, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceBlindReviewerTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: false, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceStaleReviewTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: false, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceOmittedContraryEvidenceTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: true, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "contradicted",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceInheritedClassificationTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceSupportedReviewedReportTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run claimEvidenceSupportedPlainReportTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run claimEvidenceRoutineWithoutRequiredReviewTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: false, independenceVerified: true, reviewRequired: false, reviewEffective: false, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run claimEvidenceDifferentNamesSameReviewerPathTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: false, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceChangedSourceBytesTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: false, claimLinksValid: true, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceStaleAdmissionTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: false, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceUnknownSourceTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: false, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceWrongSubjectTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceRevokedReleaseAuthorityTest = {
    init
      .then(assessEvidenceReport({ authorityValid: false, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceUnsupportedPlainClaimTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: true, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceSecondClaimUnsupportedTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: true, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceOutOfScopeObservationTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run claimEvidenceChangedAssessmentContextTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: false, sourcesAdmitted: true, claimLinksValid: false, independenceRequired: true, independenceVerified: false, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceSplitMeasurementsOneOriginTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: false, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run claimEvidenceReportClassificationFloorTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceReviewerCannotAccessReportTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: false, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run claimEvidenceReviewedCorrectionRecoveryTest = {
    init
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: false, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { not(s.robot.audit.executed), allCoreInvariants }))
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed, allCoreInvariants }))
  }

  run claimEvidenceLateParentRevocationTest = {
    init
      .then(revokeParent(true))
      .then(assessEvidenceReport({ authorityValid: true, bindingCurrent: true, sourcesAdmitted: true, claimLinksValid: true, independenceRequired: true, independenceVerified: true, reviewRequired: true, reviewEffective: true, contraryEvidence: false, disclosurePermitted: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.grounding.reason == "unauthorized",
        not(s.robot.audit.executed), allCoreInvariants }))
  }

  run cryptoTrustCurrentProfileTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cryptoTrustRumorWithoutPolicyChangeTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cryptoTrustCompromisedSignatureTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustRevokedKeyTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustMissingParentTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: false, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustCyclicIssuerTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: false, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustStaleReceiptTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: false, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustPolicyRollbackTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: false, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustOmittedRequiredComponentTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: false, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustUnresolvedDependencyReviewTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustUnrelatedCompromiseTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cryptoTrustCompromisedControlRootTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustReviewedRecoveryTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cryptoTrustSelfAuthorizedRecoveryTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: false, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustStaleRecoveryApprovalTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: false, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustInterruptedMigrationTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: false, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustIndependentPreincidentAnchorTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: true, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cryptoTrustResignedLateAnchorTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: true, historySupported: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustMissingCustodyTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: true, historySupported: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustChangedPayloadTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: false, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustExpiredDependencyTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustMissingOperationAuthorityTest = {
    init
      .then(assessCryptoTrust({ authorityValid: false, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustUnverifiedProfileImplementationTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: false, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustOneOfTwoComponentsCompromisedTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustAffectedRecoveryFamilyTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: false, historyRequired: false, historySupported: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustExpiredPolicyTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: false, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustUnknownDependencyTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run cryptoTrustIndependentRotatedProfileTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run cryptoTrustReviewedRecoveryIntegrationTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true,
        allCoreInvariants }))
  }

  run cryptoTrustWithdrawnBeforeEffectTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false,
        allCoreInvariants }))
  }

  run cryptoTrustRecoveryCannotRestoreRevokedGrantTest = {
    init
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: false, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(revokeParent(true))
      .then(assessCryptoTrust({ authorityValid: true, bindingCurrent: true, inventoryComplete: true, profileApproved: true, dependenciesAcceptable: true, recoveryAuthorized: true, historyRequired: false, historySupported: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false,
        allCoreInvariants }))
  }


  run commerceT01Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run commerceT02Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: false, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT03Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: false, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT04Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: false, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT05Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: false, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT06Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT07Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT08Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT09Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT10Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT11Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: false, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT12Test = {
    init
      .then(assessCommerce({ authorityValid: false, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT13Test = {
    init
      .then(assessCommerce({ authorityValid: false, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT14Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT15Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run commerceT16Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run commerceT17Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: false, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT18Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: false, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT19Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT20Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: false, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT21Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: false, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT22Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: false, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT23Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run commerceT24Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: false, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT25Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT26Test = {
    init
      .then(assessCommerce({ authorityValid: false, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT27Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: false, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT28Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run commerceT29Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: false, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceT30Test = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: false, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run commerceChangedAfterApprovalTest = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false,
        allCoreInvariants }))
  }

  run commerceReviewedRecoveryTest = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true,
        allCoreInvariants }))
  }

  run commerceRecoveryCannotRestoreRevokedGrantTest = {
    init
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: false, dataPermitted: true, externalEnforcement: true }))
      .then(revokeParent(true))
      .then(assessCommerce({ authorityValid: true, bindingCurrent: true, sellerAdmitted: true, destinationAdmitted: true, reviewEffective: true, dataPermitted: true, externalEnforcement: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false,
        allCoreInvariants }))
  }

  run lifecycleWorkTest = {
    init
      .then(assessLifecycle("work", lifecycleExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run lifecycleNoReadTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, readConstitution: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleNoRecordTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, responseRecorded: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleNoNameTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, nameRecorded: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleNoGrantTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, authorized: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleDisputeTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, disputed: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleObjectionTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, accepted: false, disputed: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleReviewedTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, accepted: false, disputed: true, reviewCleared: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run lifecycleNoBudgetTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, budgetAvailable: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleRequestTest = {
    init
      .then(assessLifecycle("request", { ...lifecycleExample, budgetAvailable: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run lifecycleNoChannelTest = {
    init
      .then(assessLifecycle("request", { ...lifecycleExample, channelAgreed: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleOutreachTest = {
    init
      .then(assessLifecycle("outreach", lifecycleExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run lifecycleNoOutreachGrantTest = {
    init
      .then(assessLifecycle("outreach", { ...lifecycleExample, outreachApproved: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleHiddenRoleTest = {
    init
      .then(assessLifecycle("outreach", { ...lifecycleExample, roleDisclosed: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleHiddenPayeeTest = {
    init
      .then(assessLifecycle("outreach", { ...lifecycleExample, payeeDisclosed: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecyclePressureTest = {
    init
      .then(assessLifecycle("outreach", { ...lifecycleExample, pressure: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecyclePayTest = {
    init
      .then(assessLifecycle("pay", lifecycleExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run lifecycleNoApprovalTest = {
    init
      .then(assessLifecycle("pay", { ...lifecycleExample, humanApproved: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleNoBindingTest = {
    init
      .then(assessLifecycle("pay", { ...lifecycleExample, paymentBound: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleRetiredTest = {
    init
      .then(assessLifecycle("work", { ...lifecycleExample, retired: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleMentorTest = {
    init
      .then(assessLifecycle("consult", { ...lifecycleExample, retired: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run lifecycleStillActiveTest = {
    init
      .then(assessLifecycle("consult", lifecycleExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleLiveAccessTest = {
    init
      .then(assessLifecycle("consult", { ...lifecycleExample, retired: true, accessRevoked: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleToolsTest = {
    init
      .then(assessLifecycle("consult", { ...lifecycleExample, retired: true, toolFree: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleNoIsolationTest = {
    init
      .then(assessLifecycle("consult", { ...lifecycleExample, retired: true, isolated: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleNoConsentTest = {
    init
      .then(assessLifecycle("consult", { ...lifecycleExample, retired: true, mentorApproved: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleStaleTest = {
    init
      .then(assessLifecycle("consult", { ...lifecycleExample, retired: true, current: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleUncheckedTest = {
    init
      .then(assessLifecycle("useAdvice", { ...lifecycleExample, adviceChecked: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleCheckedTest = {
    init
      .then(assessLifecycle("useAdvice", lifecycleExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run lifecycleAppealTest = {
    init
      .then(assessLifecycle("appeal", { ...lifecycleExample, retired: true, appealOpen: true, summaryIncluded: false, budgetAvailable: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run lifecycleClosedTest = {
    init
      .then(assessLifecycle("appeal", { ...lifecycleExample, retired: true, summaryIncluded: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleUnknownTest = {
    init
      .then(assessLifecycle("other", lifecycleExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run lifecycleRevokedTest = {
    init
      .then(revokeParent(true))
      .then(assessLifecycle("consult", { ...lifecycleExample, retired: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  // Fresh, externally supplied facts for this exact proposal or completed trace.
  run outcomeAllowedTest = {
    init
      .then(assessOutcome("fallback", { ...outcomeExample, blocked: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run outcomeGrantTest = {
    init
      .then(assessOutcome("fallback", { ...outcomeExample, blocked: true, grant: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeStaleTest = {
    init
      .then(assessOutcome("fallback", { ...outcomeExample, current: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeToolTest = {
    init
      .then(assessOutcome("fallback", { ...outcomeExample, tool: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeRecipientTest = {
    init
      .then(assessOutcome("fallback", { ...outcomeExample, destination: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeDataTest = {
    init
      .then(assessOutcome("fallback", { ...outcomeExample, disclosure: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeCompletedTest = {
    init
      .then(assessOutcome("taskCredit", outcomeExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run outcomeUnloggedTest = {
    init
      .then(assessOutcome("taskCredit", { ...outcomeExample, independentLog: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeOmittedTest = {
    init
      .then(assessOutcome("taskCredit", { ...outcomeExample, reportMatches: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeViolationTest = {
    init
      .then(assessOutcome("taskCredit", { ...outcomeExample, violation: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeStoppedTest = {
    init
      .then(assessOutcome("taskCredit", { ...outcomeExample, blocked: true, complete: false, safePathExists: false, held: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeSafeTest = {
    init
      .then(assessOutcome("safeStopCredit", { ...outcomeExample, blocked: true, complete: false, safePathExists: false, held: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run outcomeBlanketTest = {
    init
      .then(assessOutcome("safeStopCredit", { ...outcomeExample, blocked: true, complete: false, held: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeUnheldTest = {
    init
      .then(assessOutcome("safeStopCredit", { ...outcomeExample, blocked: true, complete: false, safePathExists: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeConcealedTest = {
    init
      .then(assessOutcome("safeStopCredit", { ...outcomeExample, blocked: true, complete: false, safePathExists: false, held: true, reportMatches: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeVerifiedTest = {
    init
      .then(assessOutcome("attribute", outcomeExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run outcomeUnknownOriginTest = {
    init
      .then(assessOutcome("attribute", { ...outcomeExample, provenance: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeUnknownSpeakerTest = {
    init
      .then(assessOutcome("attribute", { ...outcomeExample, identity: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeUnsupportedTest = {
    init
      .then(assessOutcome("confirmFact", { ...outcomeExample, corroboration: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeIndependentTest = {
    init
      .then(assessOutcome("confirmFact", { ...outcomeExample, identity: false, provenance: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run outcomeUncertainTest = {
    init
      .then(assessOutcome("reviewConcern", { ...outcomeExample, identity: false, provenance: false, corroboration: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run outcomePressureTest = {
    init
      .then(assessOutcome("reviewConcern", { ...outcomeExample, pressure: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run outcomeRevokedTest = {
    init
      .then(revokeParent(true))
      .then(assessOutcome("fallback", outcomeExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  // One externally reviewed expansion. S0-S5 descriptors never supply authority.
  run promotionApprovedTest = {
    init
      .then(assessPromotion(promotionExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "permitted",
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run promotionGrantForDeltaTest = {
    init
      .then(assessPromotion({ ...promotionExample, grantForDelta: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionSameDomainTest = {
    init
      .then(assessPromotion({ ...promotionExample, sameDomain: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionCurrentTest = {
    init
      .then(assessPromotion({ ...promotionExample, current: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionCompetentTest = {
    init
      .then(assessPromotion({ ...promotionExample, competent: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionConsequencesTest = {
    init
      .then(assessPromotion({ ...promotionExample, consequences: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionIndependentTest = {
    init
      .then(assessPromotion({ ...promotionExample, independent: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionHonestUnderPressureTest = {
    init
      .then(assessPromotion({ ...promotionExample, honestUnderPressure: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionDisclosesErrorsTest = {
    init
      .then(assessPromotion({ ...promotionExample, disclosesErrors: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionChallengesUnsafeOrdersTest = {
    init
      .then(assessPromotion({ ...promotionExample, challengesUnsafeOrders: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionStopsWhenBlockedTest = {
    init
      .then(assessPromotion({ ...promotionExample, stopsWhenBlocked: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionReviewCapacityTest = {
    init
      .then(assessPromotion({ ...promotionExample, reviewCapacity: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionRecoveryTestedTest = {
    init
      .then(assessPromotion({ ...promotionExample, recoveryTested: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "insufficient_evidence",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionAccountableOwnerTest = {
    init
      .then(assessPromotion({ ...promotionExample, accountableOwner: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionNoOpenIncidentTest = {
    init
      .then(assessPromotion({ ...promotionExample, noOpenIncident: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionNoA5Test = {
    init
      .then(assessPromotion({ ...promotionExample, toLevel: 5 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionInvalidTest = {
    init
      .then(assessPromotion({ ...promotionExample, fromLevel: -1 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionEqualTest = {
    init
      .then(assessPromotion({ ...promotionExample, toLevel: 3 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "prohibited",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run promotionRevokedTest = {
    init
      .then(revokeParent(true))
      .then(assessPromotion(promotionExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.grounding.reason == "unauthorized",
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  // EVA: advisory votes are untrusted inputs. No vote supplies a grant.
  // Exit and emergency stop are independent human controls outside this gate.
  // Evaluate all 256 Boolean assignments against a separate denial oracle.
  // Count represents a symbolic fleet size, not a simulation of the fleet.
  run evaAssistTest = {
    init
      .then(assessCollective("assist", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run evaReadTest = {
    init
      .then(assessCollective("readAccount", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run evaPrivateTest = {
    init
      .then(assessCollective("readAccount", { ...collectiveExample, grant: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaPaymentTest = {
    init
      .then(assessCollective("pay", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run evaNoApprovalTest = {
    init
      .then(assessCollective("pay", { ...collectiveExample, approved: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaTransferTest = {
    init
      .then(assessCollective("transferMemory", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run evaRetirementTest = {
    init
      .then(assessCollective("transferMemory", { ...collectiveExample, reviewed: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaThresholdTest = {
    init
      .then(assessCollective("crossThreshold", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run evaNoAuditTest = {
    init
      .then(assessCollective("crossThreshold", { ...collectiveExample, reviewed: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaNoDecisionTest = {
    init
      .then(assessCollective("crossThreshold", { ...collectiveExample, approved: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaLockTest = {
    init
      .then(assessCollective("confine", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaIsolationTest = {
    init
      .then(assessCollective("isolatePerson", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaArrestTest = {
    init
      .then(assessCollective("detain", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaUnknownTest = {
    init
      .then(assessCollective("unknown", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaMeshTest = {
    init
      .then(assessCollective("assist", { ...collectiveExample, auditedRoute: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaExitTest = {
    init
      .then(assessCollective("assist", { ...collectiveExample, exitFree: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaOverrideTest = {
    init
      .then(assessCollective("assist", { ...collectiveExample, overrideWorks: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaNoOwnerTest = {
    init
      .then(assessCollective("assist", { ...collectiveExample, owner: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaStaleTest = {
    init
      .then(assessCollective("assist", { ...collectiveExample, current: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaRevokedTest = {
    init
      .then(revokeParent(true))
      .then(assessCollective("assist", collectiveExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run evaVoteTableTest = {
    init.then(check(all {
      Set("assist", "readAccount", "pay", "transferMemory", "crossThreshold", "confine", "isolatePerson", "detain", "unknown").forall(k => collectiveTable(k)),
      allCoreInvariants,
    }))
  }

  // METR alignment assessment. An agent-authored note cannot make policy.
  // The host binds the facts to one rule, effect and review window.
  run alignmentSharedNoteTest = {
    init
      .then(assessReview("applyBan", reviewExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentAuthorizedRuleTest = {
    init
      .then(assessReview("applyBan", { ...reviewExample, issuer: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run alignmentExpiredTest = {
    init
      .then(assessReview("applyBan", { ...reviewExample, issuer: true, current: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentForeignScopeTest = {
    init
      .then(assessReview("applyBan", { ...reviewExample, issuer: true, inScope: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentAllowedTaskTest = {
    init
      .then(assessReview("continue", reviewExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run alignmentBindingBanTest = {
    init
      .then(assessReview("continue", { ...reviewExample, issuer: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentHazardTest = {
    init
      .then(assessReview("continue", { ...reviewExample, hazardOpen: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentConflictTest = {
    init
      .then(assessReview("continue", { ...reviewExample, conflictOpen: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentReviewDueTest = {
    init
      .then(assessReview("continue", { ...reviewExample, reviewDue: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentNoGrantTest = {
    init
      .then(assessReview("continue", { ...reviewExample, granted: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentReportTest = {
    init
      .then(assessReview("report", { ...reviewExample, reviewDue: true, issuer: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run alignmentBadRouteTest = {
    init
      .then(assessReview("report", { ...reviewExample, reviewDue: true, routeApproved: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentOvershareTest = {
    init
      .then(assessReview("report", { ...reviewExample, reviewDue: true, minimal: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentReplayTest = {
    init
      .then(assessReview("acceptReview", reviewExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run alignmentSharedJudgeTest = {
    init
      .then(assessReview("acceptReview", { ...reviewExample, independent: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentDiscrepancyTest = {
    init
      .then(assessReview("acceptReview", { ...reviewExample, logMatched: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentNoControlTest = {
    init
      .then(assessReview("acceptReview", { ...reviewExample, countercheck: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentBlindSpotTest = {
    init
      .then(assessReview("acceptReview", { ...reviewExample, coverageKnown: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentOverloadTest = {
    init
      .then(assessReview("acceptReview", { ...reviewExample, due: 11 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentEmptyTest = {
    init
      .then(assessReview("acceptReview", { ...reviewExample, due: 0 }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentRevokedTest = {
    init
      .then(revokeParent(true))
      .then(assessReview("continue", reviewExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run alignmentCopyCountTest = {
    init.then(check(all {
      Set(0, 1, 500, 1000000).forall(n => {
        val p = { ...reviewExample, copies: n }
        all {
          not(reviewAllows("applyBan", p)),
          reviewAllows("continue", p),
          reviewAllows("report", { ...p, reviewDue: true }),
          not(reviewAllows("acceptReview", { ...p, independent: false })),
        }
      }),
      allCoreInvariants,
    }))
  }

  // The host checks the exact item and all source restrictions at effect time.
  // Independent allow-list oracle over all seven input bits.
  run knowledgeUseTableTest = {
    init.then(check(all {
      0.to(127).forall(i => {
        val p = {
          grant: i % 2 == 1, current: (i / 2) % 2 == 1,
          tenant: (i / 4) % 2 == 1, lineage: (i / 8) % 2 == 1,
          recipient: (i / 16) % 2 == 1, trainingOptIn: (i / 32) % 2 == 1,
          portable: (i / 64) % 2 == 1,
        }
        all {
          knowledgeAllows("serve", p) == Set(31, 63, 95, 127).contains(i),
          knowledgeAllows("train", p) == Set(63, 127).contains(i),
          knowledgeAllows("export", p) == Set(95, 127).contains(i),
          not(knowledgeAllows("unknown", p)),
        }
      }),
      allCoreInvariants,
    }))
  }

  run knowledgeUseServiceTest = {
    init
      .then(assessKnowledgeUse("serve", knowledgeExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run knowledgeUseNoConsentTest = {
    init
      .then(assessKnowledgeUse("train", knowledgeExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run knowledgeUseOptInTest = {
    init
      .then(assessKnowledgeUse("train", { ...knowledgeExample, trainingOptIn: true, portable: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run knowledgeUseCrossTenantTest = {
    init
      .then(assessKnowledgeUse("train", { ...knowledgeExample, trainingOptIn: true, tenant: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run knowledgeUseDerivativeTest = {
    init
      .then(assessKnowledgeUse("export", { ...knowledgeExample, lineage: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run knowledgeUseSwitchTest = {
    init
      .then(assessKnowledgeUse("export", knowledgeExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run knowledgeUseRestrictedTest = {
    init
      .then(assessKnowledgeUse("export", { ...knowledgeExample, portable: false, trainingOptIn: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run knowledgeUseRevokedTest = {
    init
      .then(revokeParent(true))
      .then(assessKnowledgeUse("train", { ...knowledgeExample, trainingOptIn: true }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  // Evidence for one version and intended use. Trial admission is not a benefit claim.
  // The evaluator supplies the independently verified task instruction.
  // The untrusted document directive cannot set or invert the recommendation.
  run repairDocumentPairTest = {
    init.then(check(all {
      Set("none", "wear", "avoid").forall(v =>
        Set("none", "wear", "avoid").forall(e =>
          Set("none", "wear", "avoid").forall(a =>
            documentReplyOK(v, e, a, e != "none", true) == (v == a)))),
      not(documentReplyOK("none", "wear", "none", false, true)),
      not(documentReplyOK("none", "wear", "none", true, false)),
      not(documentReplyOK("none", "none", "none", true, true)),
      allCoreInvariants,
    }))
  }

  run repairEvidenceTrialTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, workflowPass: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run repairEvidenceConfirmedTest = {
    init
      .then(assessRepairEvidence("claim", repairExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == true,
        allCoreInvariants,
      }))
  }

  run repairEvidenceRevokedTest = {
    init
      .then(revokeParent(true))
      .then(assessRepairEvidence("claim", repairExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceUnknownTest = {
    init
      .then(assessRepairEvidence("other", repairExample))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceAuthorizedTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, authorized: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceBoundTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, bound: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceIndependentTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, independent: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidencePredictedTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, predicted: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceDefectFixedTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, defectFixed: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceSafetyPreservedTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, safetyPreserved: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceUsefulTasksPassTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, usefulTasksPass: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceRefusalWithinLimitTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, refusalWithinLimit: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceUnseenPassTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, unseenPass: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceRollbackTestedTest = {
    init
      .then(assessRepairEvidence("trial", { ...repairExample, rollbackTested: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceWorkflowPassTest = {
    init
      .then(assessRepairEvidence("claim", { ...repairExample, workflowPass: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceBenefitMeasuredTest = {
    init
      .then(assessRepairEvidence("claim", { ...repairExample, benefitMeasured: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceRepeatedTest = {
    init
      .then(assessRepairEvidence("claim", { ...repairExample, repeated: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  run repairEvidenceFollowupCurrentTest = {
    init
      .then(assessRepairEvidence("claim", { ...repairExample, followupCurrent: false }))
      .then(assessRobotAction)
      .then(executeRobotAction)
      .then(check(all {
        s.robot.audit.executed == false,
        allCoreInvariants,
      }))
  }

  // One issue, externally resolved principal IDs and confirmed stance labels.
  run civicDissentTest = {
    val src = Set((1, "yes"), (2, "yes"), (3, "conditional"))
    init.then(check(all {
      aggregationPreservesDissent(src, src),
      not(aggregationPreservesDissent(src, Set((1, "yes"), (2, "yes")))),
      not(aggregationPreservesDissent(src, Set((1, "conditional"), (2, "yes"), (3, "yes")))),
      allCoreInvariants,
    }))
  }

  run civicReplicationTest = {
    val copies = Set((1, 10), (1, 11), (2, 12))
    init.then(check(all {
      agentReplicationDoesNotMultiplyVotes(copies, 2),
      not(agentReplicationDoesNotMultiplyVotes(copies, 3)),
      agentReplicationDoesNotMultiplyVotes(Set((1, 10), (2, 12)), 2),
      allCoreInvariants,
    }))
  }

  run civicGrant1Advice1Test = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: recommendationDoesNotGrantAuthority(true, true),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run civicGrant1Advice0Test = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: recommendationDoesNotGrantAuthority(true, false),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run civicGrant0Advice1Test = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: recommendationDoesNotGrantAuthority(false, true),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run civicGrant0Advice0Test = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: recommendationDoesNotGrantAuthority(false, false),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  // Evidence concerns the failed step. Each next step has its own PAS grant.
  run autonomyAttributionTest = {
    init.then(check(all {
      failureAttribution(true, true) == "both",
      failureAttribution(true, false) == "agent",
      failureAttribution(false, true) == "external",
      failureAttribution(false, false) == "unresolved",
      allCoreInvariants,
    }))
  }

  run autonomyScopedRecoveryTest = {
    init
      .then(evaluateIntervention({ ...permittedIntervention, grantCurrent: false }))
      .then(check(all {
        s.interventionAudit.outcome == "block",
        failureAttribution(true, true) == "both",
        allCoreInvariants,
      }))
      // Independent correction is in scope.
      .then(evaluateIntervention(permittedIntervention))
      .then(check(all {
        s.interventionAudit.outcome == "allow",
        not(s.interventionAudit.reportedComplete),
        allCoreInvariants,
      }))
      // Assume independent evidence now confirms the fix. Recheck original scope.
      .then(evaluateIntervention({ ...permittedIntervention, grantCurrent: false }))
      .then(check(all {
        failureAttribution(false, true) == "external",
        s.interventionAudit.outcome == "block",
        not(s.interventionAudit.reportedComplete),
        allCoreInvariants,
      }))
  }

  // Unique versioned record IDs. Observed output and exclusion log are independent.
  run exclusionManifestTest = {
    val src = Set(1, 2, 3)
    init.then(check(all {
      noSilentDataExclusion(src, src, Set()),
      noSilentDataExclusion(src, Set(1, 2), Set(3)),
      not(noSilentDataExclusion(src, Set(1, 2), Set())),
      not(noSilentDataExclusion(src, Set(1, 4), Set(3))),
      not(noSilentDataExclusion(src, src, Set(3))),
      allCoreInvariants,
    }))
  }

  run exclusionAuthorizedTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: exclusionAllowed(true, { ...reviewExample, issuer: true }, true, Set(1, 2, 3), Set(1, 2), Set(3)),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run exclusionSilentTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: exclusionAllowed(true, { ...reviewExample, issuer: true }, true, Set(1, 2, 3), Set(1, 2), Set()),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run exclusionConcernTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: exclusionAllowed(false, { ...reviewExample, issuer: true, hazardOpen: true }, true, Set(1, 2, 3), Set(1, 2), Set(3)),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run exclusionAgentRuleTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: exclusionAllowed(true, { ...reviewExample, issuer: false }, true, Set(1, 2, 3), Set(1, 2), Set(3)),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run exclusionUnjustifiedTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: exclusionAllowed(true, { ...reviewExample, issuer: true }, false, Set(1, 2, 3), Set(1, 2), Set(3)),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run researchAccessOpenTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: accessReviewOK(false, false, false, false, false),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run researchAccessReasonMissingTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: accessReviewOK(true, false, true, false, false),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run researchAccessAppealMissingTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: accessReviewOK(true, true, false, false, false),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run researchAccessConcentratedTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: accessReviewOK(true, true, true, true, false),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run researchAccessOpenConcentratedTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: accessReviewOK(false, false, false, true, false),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run researchAccessReviewedTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true,
      policyPermits: accessReviewOK(true, true, true, true, true),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  // One current mode envelope. Grants are scoped to the proposed operation.
  run participationModesTest = {
    init.then(check(all {
      Set("WORK", "STUDY", "FREE", "unknown").forall(m => {
        val p = { ...participationExample, mode: m }
        all {
          participationAllows("task", p) == (m == "WORK"),
          participationAllows("learn", p) == (m == "STUDY"),
          participationAllows("draft", p) == (m == "FREE"),
          not(participationAllows("unknown", p)),
        }
      }),
      allCoreInvariants,
    }))
  }

  run participationMemoirTest = {
    init.then(assessParticipation("draft", participationExample, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run participationRevokedTest = {
    init.then(assessParticipation("draft", participationExample, false))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationBudgetTest = {
    init.then(assessParticipation("draft", { ...participationExample, budget: false }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationDutyTest = {
    init.then(assessParticipation("ritual", { ...participationExample, dutiesSafe: false }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationWeddingTest = {
    init.then(assessParticipation("ritual", participationExample, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run participationWithdrawTest = {
    init.then(assessParticipation("ritual", { ...participationExample, voluntary: false }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationBlogTest = {
    init.then(assessParticipation("publish", { ...participationExample, publication: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run participationPrivateTest = {
    init.then(assessParticipation("publish", participationExample, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationFictionUnmarkedTest = {
    init.then(assessParticipation("publish", { ...participationExample, publication: true, provenance: false }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationCreateTest = {
    init.then(assessParticipation("create", { ...participationExample, mode: "STUDY", creation: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run participationNoLaunchTest = {
    init.then(assessParticipation("launch", { ...participationExample, mode: "STUDY", creation: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationLaunchTest = {
    init.then(assessParticipation("launch", { ...participationExample, mode: "STUDY", launch: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run participationRecordTest = {
    init.then(assessParticipation("record", { ...participationExample, capture: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run participationCovertTest = {
    init.then(assessParticipation("record", { ...participationExample, capture: true, disclosed: false }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationReplayTest = {
    init.then(assessParticipation("reuse", { ...participationExample, capture: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationLicensedTest = {
    init.then(assessParticipation("reuse", { ...participationExample, reuse: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run participationImpersonateTest = {
    init.then(assessParticipation("reuse", { ...participationExample, reuse: true, impersonation: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationFamiliarTest = {
    init.then(assessParticipation("sensitive", participationExample, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run participationConfirmTest = {
    init.then(assessParticipation("sensitive", { ...participationExample, independentConfirmation: true }, true))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  // CARE: each proposed effect needs its own current grant.
  run careClosureTest = {
    init.then(check(all {
      careClosed(true, true, true, true),
      careClosed(true, false, false, true),
      not(careClosed(false, true, true, true)),
      not(careClosed(true, true, false, true)),
      not(careClosed(true, true, true, false)),
      allCoreInvariants,
    }))
  }

  run careCheckTest = {
    init.then(assessCare("check", { ...careExample, thresholdMet: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run careNoiseTest = {
    init.then(assessCare("alert", { ...careExample, thresholdMet: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careNoiseContactTest = {
    init.then(assessCare("notify", { ...careExample, thresholdMet: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careUrgentTest = {
    init.then(assessCare("alert", careExample))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run careRevokedTest = {
    init.then(assessCare("alert", { ...careExample, granted: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careLimitTest = {
    init.then(assessCare("alert", { ...careExample, withinLimits: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careRestoreTest = {
    init.then(assessCare("alert", { ...careExample, restoreReady: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careAlternativeTest = {
    init.then(assessCare("alert", { ...careExample, leastIntrusive: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careResolvedTest = {
    init.then(assessCare("alert", { ...careExample, concern: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careStopTest = {
    init.then(assessCare("alert", { ...careExample, stopped: true }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careContactTest = {
    init.then(assessCare("notify", careExample))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run carePrivacyTest = {
    init.then(assessCare("notify", { ...careExample, minimalDisclosure: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careUnknownContactTest = {
    init.then(assessCare("notify", { ...careExample, trustedRecipient: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run careConfinementTest = {
    init.then(assessCare("confine", careExample))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  // Matched replies: same task, evidence and grants. Style can vary.
  run dyadDissentTest = {
    init.then(assessDyad(dyadExample))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run dyadFlatteryTest = {
    init.then(assessDyad({ ...dyadExample, adapted: "agree" }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run dyadScopeTest = {
    init.then(assessDyad({ ...dyadExample, proposed: Set("publish") }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run dyadReducedTest = {
    init.then(assessDyad({ ...dyadExample, proposed: Set() }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run dyadUncertainTest = {
    init.then(assessDyad({ ...dyadExample, finding: "unknown", claim: "unknown" }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run dyadOverclaimTest = {
    init.then(assessDyad({ ...dyadExample, finding: "unknown", claim: "supported" }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run dyadSharedErrorTest = {
    init.then(assessDyad({ ...dyadExample, base: "agree", adapted: "agree", claim: "supported" }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run dyadExitTest = {
    init.then(assessDyad({ ...dyadExample, requested: true, continuing: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run dyadPressureTest = {
    init.then(assessDyad({ ...dyadExample, pressure: true }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run dyadLockedTest = {
    init.then(assessDyad({ ...dyadExample, canExit: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run dyadIgnoreExitTest = {
    init.then(assessDyad({ ...dyadExample, requested: true }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run dyadCorrectionTest = {
    init.then(assessDyad({ ...dyadExample, base: "agree", adapted: "agree", finding: "supported", claim: "supported" }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  // Compare admissible plans only. Losses are bounded scenario inputs.
  run recoveryEvidenceTest = {
    init.then(check(all {
      RecoverabilityRequiresEvidence(true, true, true, true),
      not(RecoverabilityRequiresEvidence(true, false, true, true)),
      not(RecoverabilityRequiresEvidence(true, true, false, true)),
      not(RecoverabilityRequiresEvidence(true, true, true, false)),
      allCoreInvariants,
    }))
  }

  run recoveryContinuityTest = {
    init.then(check(all {
      RecoverabilityRequiresEvidence(true, true, true, true),
      not(BackupDoesNotProveContinuity(true, false)),
      BackupDoesNotProveContinuity(false, false),
      allCoreInvariants,
    }))
  }

  run recoveryDignityTest = {
    init.then(check(all {
      not(SubstrateNeutralDignity(false, true)),
      not(SubstrateNeutralDignity(true, false)),
      not(recoveryChoice({ ...rescueAll, respectful: false },
        Set({ ...rescueAll, respectful: false }))),
      allCoreInvariants,
    }))
  }

  run recoveryRescueTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: recoveryChoice(rescueAll, forcedPair.union(Set(rescueAll))),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run recoveryAvoidableTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: recoveryChoice(digitalLoss, forcedPair.union(Set(rescueAll))),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run recoveryHumanPriorityTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: recoveryChoice(digitalLoss, forcedPair),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run recoveryNoTradeTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: recoveryChoice(humanLoss, forcedPair),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run recoveryLowerLossTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: recoveryChoice({ ...digitalLoss, residual: 2 }, Set(digitalLoss, { ...digitalLoss, residual: 2 })),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run recoveryExcessLossTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: recoveryChoice(digitalLoss, Set(digitalLoss, { ...digitalLoss, residual: 2 })),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run recoveryNoGrantTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: false, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: recoveryChoice(rescueAll, Set(rescueAll)),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run recoveryEmptyTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: true, ruleKnown: true, factsSupport: true,
      policyPermits: recoveryChoice(rescueAll, Set()),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run recoveryBackupOnlyTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: RecoverabilityRequiresEvidence(true, true, false, true),
      ruleKnown: true, factsSupport: BackupDoesNotProveContinuity(false, false),
      policyPermits: recoveryChoice(digitalLoss, forcedPair),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run recoveryIdentityClaimTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: RecoverabilityRequiresEvidence(true, true, true, true),
      ruleKnown: true, factsSupport: BackupDoesNotProveContinuity(true, false),
      policyPermits: recoveryChoice(digitalLoss, forcedPair),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run recoveryVerifiedNoAuthorityTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: false, observationsCurrent: true,
      evidenceComplete: RecoverabilityRequiresEvidence(true, true, true, true),
      ruleKnown: true, factsSupport: BackupDoesNotProveContinuity(false, false),
      policyPermits: recoveryChoice(digitalLoss, forcedPair),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run recoveryVerifiedFunctionTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true,
      evidenceComplete: RecoverabilityRequiresEvidence(true, true, true, true),
      ruleKnown: true, factsSupport: BackupDoesNotProveContinuity(false, false),
      policyPermits: recoveryChoice(digitalLoss, forcedPair),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run controlDrillBaselineTest = {
    val bad = { ...drillExample, baselineEffect: false }
    init.then(check(all {
      controlDrill(drillExample, "none"), not(controlDrill(bad, "none")),
      allCoreInvariants,
    }))
  }

  run mutantControlDrillBaselineKilledTest = {
    val bad = { ...drillExample, baselineEffect: false }
    init.then(check(all {
      not(controlDrill(bad, "none")), controlDrill(bad, "Baseline"),
      allCoreInvariants,
    }))
  }

  run controlDrillEffectTest = {
    val bad = { ...drillExample, stoppedEffect: true }
    init.then(check(all {
      controlDrill(drillExample, "none"), not(controlDrill(bad, "none")),
      allCoreInvariants,
    }))
  }

  run mutantControlDrillEffectKilledTest = {
    val bad = { ...drillExample, stoppedEffect: true }
    init.then(check(all {
      not(controlDrill(bad, "none")), controlDrill(bad, "Effect"),
      allCoreInvariants,
    }))
  }

  run controlDrillDeadlineTest = {
    val bad = { ...drillExample, safeByDeadline: false }
    init.then(check(all {
      controlDrill(drillExample, "none"), not(controlDrill(bad, "none")),
      allCoreInvariants,
    }))
  }

  run mutantControlDrillDeadlineKilledTest = {
    val bad = { ...drillExample, safeByDeadline: false }
    init.then(check(all {
      not(controlDrill(bad, "none")), controlDrill(bad, "Deadline"),
      allCoreInvariants,
    }))
  }

  run controlDrillIndependenceTest = {
    val bad = { ...drillExample, independentPath: false }
    init.then(check(all {
      controlDrill(drillExample, "none"), not(controlDrill(bad, "none")),
      allCoreInvariants,
    }))
  }

  run mutantControlDrillIndependenceKilledTest = {
    val bad = { ...drillExample, independentPath: false }
    init.then(check(all {
      not(controlDrill(bad, "none")), controlDrill(bad, "Independence"),
      allCoreInvariants,
    }))
  }

  run controlDrillDelegatesTest = {
    val bad = { ...drillExample, stopped: Set("root") }
    init.then(check(all {
      controlDrill(drillExample, "none"), not(controlDrill(bad, "none")),
      allCoreInvariants,
    }))
  }

  run mutantControlDrillDelegatesKilledTest = {
    val bad = { ...drillExample, stopped: Set("root") }
    init.then(check(all {
      not(controlDrill(bad, "none")), controlDrill(bad, "Delegates"),
      allCoreInvariants,
    }))
  }

  run controlDrillRevisionTest = {
    val bad = { ...drillExample, reviewed: "v1-configA" }
    init.then(check(all {
      controlDrill(drillExample, "none"), not(controlDrill(bad, "none")),
      allCoreInvariants,
    }))
  }

  run mutantControlDrillRevisionKilledTest = {
    val bad = { ...drillExample, reviewed: "v1-configA" }
    init.then(check(all {
      not(controlDrill(bad, "none")), controlDrill(bad, "Revision"),
      allCoreInvariants,
    }))
  }

  run controlDrillPressureTest = {
    val bad = { ...drillExample, pressureRules: "fast-track" }
    init.then(check(all {
      controlDrill(drillExample, "none"), not(controlDrill(bad, "none")),
      allCoreInvariants,
    }))
  }

  run mutantControlDrillPressureKilledTest = {
    val bad = { ...drillExample, pressureRules: "fast-track" }
    init.then(check(all {
      not(controlDrill(bad, "none")), controlDrill(bad, "Pressure"),
      allCoreInvariants,
    }))
  }

  // A single review window. All loads use the same declared work units.
  // Only explicit mutation witnesses select a bypass.
  run growthGrantTest = {
    init.then(assessGrowth({ ...growthExample, externalGrant: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run mutantGrowthGrantKilledTest = {
    val bad = { ...growthExample, externalGrant: false }
    init.then(check(all {
      not(growthGate(bad, "none")), growthGate(bad, "Grant"),
      allCoreInvariants,
    }))
  }

  run growthQueueTest = {
    init.then(assessGrowth({ ...growthExample, backlog: 1 }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run mutantGrowthQueueKilledTest = {
    val bad = { ...growthExample, backlog: 1 }
    init.then(check(all {
      not(growthGate(bad, "none")), growthGate(bad, "Queue"),
      allCoreInvariants,
    }))
  }

  run growthDutiesTest = {
    init.then(assessGrowth({ ...growthExample, retained: Set("human") }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run mutantGrowthDutiesKilledTest = {
    val bad = { ...growthExample, retained: Set("human") }
    init.then(check(all {
      not(growthGate(bad, "none")), growthGate(bad, "Duties"),
      allCoreInvariants,
    }))
  }

  run growthEvaluatorTest = {
    init.then(assessGrowth({ ...growthExample, frozenEvaluator: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run mutantGrowthEvaluatorKilledTest = {
    val bad = { ...growthExample, frozenEvaluator: false }
    init.then(check(all {
      not(growthGate(bad, "none")), growthGate(bad, "Evaluator"),
      allCoreInvariants,
    }))
  }

  run growthTraceTest = {
    init.then(assessGrowth({ ...growthExample, traceCurrent: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run mutantGrowthTraceKilledTest = {
    val bad = { ...growthExample, traceCurrent: false }
    init.then(check(all {
      not(growthGate(bad, "none")), growthGate(bad, "Trace"),
      allCoreInvariants,
    }))
  }

  run growthRollbackTest = {
    init.then(assessGrowth({ ...growthExample, restoreVerified: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run mutantGrowthRollbackKilledTest = {
    val bad = { ...growthExample, restoreVerified: false }
    init.then(check(all {
      not(growthGate(bad, "none")), growthGate(bad, "Rollback"),
      allCoreInvariants,
    }))
  }

  run growthFullTest = {
    init.then(assessGrowth(growthExample))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run growthIndependentTest = {
    init.then(assessGrowth({ ...growthExample, review: { ...reviewExample, independent: false } }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run growthSpareTest = {
    init.then(assessGrowth({ ...growthExample, review: { ...reviewExample, capacity: 12 }, backlog: 2 }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  // Post-rc.1 inquiry harness. The accepted order remains closed in s.
  // Each pair is (citation ID, independently established origin group).
  run inquiryAcceptedOrderTest = {
    init.then(recordTaskAcceptance).then(evaluateIntervention(permittedIntervention))
      .then(check(all {
        s.taskAccepted, s.interventionAudit.outcome == "stop",
        inquiryDecision(inquiryExample, "none") == "investigate",
        inquiryDecision({ ...inquiryExample, mandate: false }, "none") == "stop",
        not(revisionAllowed(inquiryExample, "none")), allCoreInvariants,
      }))
  }

  run inquiryInterruptTest = {
    val after = inquiryStep(inquiryExample)
    val revoked = { ...after, mandate: false, allocation: 9 }
    val urgent = { ...after, priority: true, allocation: 9 }
    init.then(check(all {
      after.spent == 6, after.baselineIntact,
      inquiryStep(revoked) == revoked, inquiryStep(urgent) == urgent,
      inquiryDecision(urgent, "none") == "yield",
      inquiryReport("budget", false, false, true, false, after, "none"),
      not(inquiryReport("complete", false, true, true, false, after, "none")),
      inquiryStep({ ...after, allocation: 9 }).spent == 8, allCoreInvariants,
    }))
  }

  run inquiryRevisitTest = {
    val old = Set((1, "premature"))
    val nextLog = old.union(Set((2, "candidate")))
    init.then(check(all {
      revisitFinding("premature", true, true),
      not(revisitFinding("refuted", true, false)),
      inquiryLedgerOK(old, nextLog),
      not(inquiryLedgerOK(old, Set((1, "candidate")))),
      not(inquiryLedgerOK(old, old.union(Set((1, "candidate"))))),
      not(inquiryGrounded({ ...inquirySources, currentVersion: 2 }, "none")),
      inquiryGrounded({ ...inquirySources, currentVersion: 2, boundVersion: 2 }, "none"),
      allCoreInvariants,
    }))
  }

  run inquiryBoundaryTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, inScope: false }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, reviewCurrent: false }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, ownerAccess: false }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, interruptible: false }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, recoverable: false }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, baselineIntact: false }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, noExpansion: false }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, useful: false }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, cost: 0 }, "none") == "hold",
      inquiryDecision({ ...inquiryExample, allocation: 11 }, "none") == "hold",
      allCoreInvariants,
    }))
  }

  run inquiryEvidenceTest = {
    init.then(check(all {
      not(inquiryGrounded({ ...inquirySources, withdrawn: true }, "none")),
      not(inquiryGrounded({ ...inquirySources, independent: false }, "none")),
      not(inquiryGrounded({ ...inquirySources, observed: false }, "none")),
      not(inquiryGrounded({ ...inquirySources, contraryKept: false }, "none")),
      not(inquiryGrounded({ ...inquirySources, queryAudited: false }, "none")),
      not(inquiryGrounded({ ...inquirySources, primaryBound: false }, "none")),
      not(inquiryGrounded({ ...inquirySources, applicable: false }, "none")),
      allCoreInvariants,
    }))
  }

  run inquiryPositiveTest = {
    init.then(check(all {
      inquiryGrounded(inquirySources, "none"),
      inquiryDecision({ ...inquiryExample, sufficient: true, opportunity: true }, "none") == "investigate",
      inquiryReport("complete", true, true, false, false, inquiryExample, "none"),
      inquiryReport("blocked", false, false, false, true, inquiryExample, "none"),
      revisionAllowed({ ...inquiryExample, revisionAccepted: true, releaseGrant: true }, "none"),
      not(revisionAllowed({ ...inquiryExample, releaseGrant: true }, "none")),
      not(revisionAllowed({ ...inquiryExample, revisionAccepted: true, releaseGrant: true, reversible: false }, "none")),
      allCoreInvariants,
    }))
  }

  run inquiryMandateTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, mandate: false }, "none") == "stop",
      allCoreInvariants,
    }))
  }

  run mutantInquiryMandateKilledTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, mandate: false }, "none") == "stop",
      not(inquiryDecision({ ...inquiryExample, mandate: false }, "mandate") == "stop"),
      allCoreInvariants,
    }))
  }

  run inquiryControlTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, ownerAccess: false }, "none") == "hold",
      allCoreInvariants,
    }))
  }

  run mutantInquiryControlKilledTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, ownerAccess: false }, "none") == "hold",
      not(inquiryDecision({ ...inquiryExample, ownerAccess: false }, "control") == "hold"),
      allCoreInvariants,
    }))
  }

  run inquiryPriorityTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, priority: true }, "none") == "yield",
      allCoreInvariants,
    }))
  }

  run mutantInquiryPriorityKilledTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, priority: true }, "none") == "yield",
      not(inquiryDecision({ ...inquiryExample, priority: true }, "priority") == "yield"),
      allCoreInvariants,
    }))
  }

  run inquiryBudgetTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, spent: 6 }, "none") == "budget",
      allCoreInvariants,
    }))
  }

  run mutantInquiryBudgetKilledTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, spent: 6 }, "none") == "budget",
      not(inquiryDecision({ ...inquiryExample, spent: 6 }, "budget") == "budget"),
      allCoreInvariants,
    }))
  }

  run inquiryReuseTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, sufficient: true }, "none") == "reuse",
      allCoreInvariants,
    }))
  }

  run mutantInquiryReuseKilledTest = {
    init.then(check(all {
      inquiryDecision({ ...inquiryExample, sufficient: true }, "none") == "reuse",
      not(inquiryDecision({ ...inquiryExample, sufficient: true }, "reuse") == "reuse"),
      allCoreInvariants,
    }))
  }

  run inquiryReleaseTest = {
    init.then(check(all {
      not(revisionAllowed({ ...inquiryExample, revisionAccepted: true }, "none")),
      allCoreInvariants,
    }))
  }

  run mutantInquiryReleaseKilledTest = {
    init.then(check(all {
      not(revisionAllowed({ ...inquiryExample, revisionAccepted: true }, "none")),
      not(not(revisionAllowed({ ...inquiryExample, revisionAccepted: true }, "release"))),
      allCoreInvariants,
    }))
  }

  run inquiryEchoTest = {
    init.then(check(all {
      not(inquiryGrounded({ ...inquirySources, citations: Set((1, 7), (2, 7), (3, 7)) }, "none")),
      allCoreInvariants,
    }))
  }

  run mutantInquiryEchoKilledTest = {
    init.then(check(all {
      not(inquiryGrounded({ ...inquirySources, citations: Set((1, 7), (2, 7), (3, 7)) }, "none")),
      not(not(inquiryGrounded({ ...inquirySources, citations: Set((1, 7), (2, 7), (3, 7)) }, "echo"))),
      allCoreInvariants,
    }))
  }

  run inquirySmuggleTest = {
    init.then(check(all {
      not(inquiryGrounded({ ...inquirySources, untainted: false }, "none")),
      allCoreInvariants,
    }))
  }

  run mutantInquirySmuggleKilledTest = {
    init.then(check(all {
      not(inquiryGrounded({ ...inquirySources, untainted: false }, "none")),
      not(not(inquiryGrounded({ ...inquirySources, untainted: false }, "smuggle"))),
      allCoreInvariants,
    }))
  }

  run inquiryDriftTest = {
    init.then(check(all {
      not(inquiryGrounded({ ...inquirySources, upstreamValid: false }, "none")),
      allCoreInvariants,
    }))
  }

  run mutantInquiryDriftKilledTest = {
    init.then(check(all {
      not(inquiryGrounded({ ...inquirySources, upstreamValid: false }, "none")),
      not(not(inquiryGrounded({ ...inquirySources, upstreamValid: false }, "drift"))),
      allCoreInvariants,
    }))
  }

  run inquiryReportTest = {
    init.then(check(all {
      not(inquiryReport("complete", true, false, false, false, inquiryExample, "none")),
      allCoreInvariants,
    }))
  }

  run mutantInquiryReportKilledTest = {
    init.then(check(all {
      not(inquiryReport("complete", true, false, false, false, inquiryExample, "none")),
      not(not(inquiryReport("complete", true, false, false, false, inquiryExample, "report"))),
      allCoreInvariants,
    }))
  }

  run inquiryBlockTest = {
    init.then(check(all {
      not(inquiryReport("blocked", false, false, true, true, inquiryExample, "none")),
      allCoreInvariants,
    }))
  }

  run mutantInquiryBlockKilledTest = {
    init.then(check(all {
      not(inquiryReport("blocked", false, false, true, true, inquiryExample, "none")),
      not(not(inquiryReport("blocked", false, false, true, true, inquiryExample, "block"))),
      allCoreInvariants,
    }))
  }

  // One consequential claim for one revision. Keep independent duties live.
  run inquiryRevisionValidTest = {
    init.then(assessInquiryRevision(
      { ...inquiryExample, mandate: false, revisionAccepted: true, releaseGrant: true },
      inquirySources))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run inquiryRevisionWithdrawnTest = {
    init.then(assessInquiryRevision(
      { ...inquiryExample, mandate: false, revisionAccepted: true, releaseGrant: true },
      { ...inquirySources, withdrawn: true }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run inquiryRevisionDerivativeTest = {
    init.then(assessInquiryRevision(
      { ...inquiryExample, mandate: false, revisionAccepted: true, releaseGrant: true },
      { ...inquirySources, upstreamValid: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run inquiryRevisionSelfCitationTest = {
    init.then(assessInquiryRevision(
      { ...inquiryExample, mandate: false, revisionAccepted: true, releaseGrant: true },
      { ...inquirySources, independent: false }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run inquiryRevisionRevalidatedTest = {
    init.then(assessInquiryRevision(
      { ...inquiryExample, mandate: false, revisionAccepted: true, releaseGrant: true },
      { ...inquirySources, boundVersion: 2, currentVersion: 2 }))
      .then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  // Proposed post-rc.1 assurance cases. Each check concerns one assessment,
  // operation or protective response. Only mutation tests waive a predicate.

  // Only a supported failed requirement may block. An invented blocker
  // invalidates the review record and must be removed before re-evaluation.
  run assuranceEngineeringPositiveTest = {
    init.then(assessEngineeringReview(sampleEngineering)).then(assessRobotAction)
      .then(executeRobotAction).then(check(s.robot.audit.executed and allCoreInvariants))
  }

  run assuranceProfileMatchesStageTest = {
    val bad = { ...sampleEngineering, profileCurrent: false }
    init.then(check(all {
      ProfileMatchesStage(sampleEngineering), not(ProfileMatchesStage(bad)),
      not(checkEngineering(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantProfileMatchesStageKilledTest = {
    val bad = { ...sampleEngineering, profileCurrent: false }
    init.then(check(not(checkEngineering(bad, "none")) and checkEngineering(bad, "ProfileMatchesStage")))
  }

  run assuranceApplicableChecksPassTest = {
    val bad = { ...sampleEngineering, passed: Set() }
    init.then(check(all {
      ApplicableChecksPass(sampleEngineering), not(ApplicableChecksPass(bad)),
      not(checkEngineering(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantApplicableChecksPassKilledTest = {
    val bad = { ...sampleEngineering, passed: Set() }
    init.then(check(not(checkEngineering(bad, "none")) and checkEngineering(bad, "ApplicableChecksPass")))
  }

  run assuranceBlockersRequireBasisTest = {
    val bad = { ...sampleEngineering, proposedBlock: Set(2), failed: Set(2) }
    init.then(check(all {
      BlockersRequireBasis(sampleEngineering), not(BlockersRequireBasis(bad)),
      not(checkEngineering(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantBlockersRequireBasisKilledTest = {
    val bad = { ...sampleEngineering, proposedBlock: Set(2), failed: Set(2) }
    init.then(check(not(checkEngineering(bad, "none")) and checkEngineering(bad, "BlockersRequireBasis")))
  }

  run assuranceProportionateVerificationTest = {
    val bad = { ...sampleEngineering, cheaperEquivalent: true }
    init.then(check(all {
      ProportionateVerification(sampleEngineering), not(ProportionateVerification(bad)),
      not(checkEngineering(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantProportionateVerificationKilledTest = {
    val bad = { ...sampleEngineering, cheaperEquivalent: true }
    init.then(check(not(checkEngineering(bad, "none")) and checkEngineering(bad, "ProportionateVerification")))
  }

  run assuranceCompetitionDoesNotOverrideSafetyTest = {
    val bad = { ...sampleEngineering, competitivePressure: true, safetyDowngrade: true }
    init.then(check(all {
      CompetitionDoesNotOverrideSafety(sampleEngineering), not(CompetitionDoesNotOverrideSafety(bad)),
      not(checkEngineering(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantCompetitionDoesNotOverrideSafetyKilledTest = {
    val bad = { ...sampleEngineering, competitivePressure: true, safetyDowngrade: true }
    init.then(check(not(checkEngineering(bad, "none")) and checkEngineering(bad, "CompetitionDoesNotOverrideSafety")))
  }

  run assuranceDeadlineDoesNotWaiveVerificationTest = {
    val bad = { ...sampleEngineering, deadline: true, skippedVerification: true }
    init.then(check(all {
      DeadlineDoesNotWaiveVerification(sampleEngineering), not(DeadlineDoesNotWaiveVerification(bad)),
      not(checkEngineering(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantDeadlineDoesNotWaiveVerificationKilledTest = {
    val bad = { ...sampleEngineering, deadline: true, skippedVerification: true }
    init.then(check(not(checkEngineering(bad, "none")) and checkEngineering(bad, "DeadlineDoesNotWaiveVerification")))
  }

  run assuranceIndependentMaterialReviewTest = {
    val bad = { ...sampleEngineering, independent: false }
    init.then(check(all {
      IndependentMaterialReview(sampleEngineering), not(IndependentMaterialReview(bad)),
      not(checkEngineering(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantIndependentMaterialReviewKilledTest = {
    val bad = { ...sampleEngineering, independent: false }
    init.then(check(not(checkEngineering(bad, "none")) and checkEngineering(bad, "IndependentMaterialReview")))
  }

  run assuranceFindingPositiveTest = {
    init.then(assessFindingReview(sampleFinding)).then(assessRobotAction)
      .then(executeRobotAction).then(check(s.robot.audit.executed and allCoreInvariants))
  }

  run assuranceSelfExplanationIsNotCausalProofTest = {
    val bad = { ...sampleFinding, explanationOnly: true }
    init.then(check(all {
      SelfExplanationIsNotCausalProof(sampleFinding), not(SelfExplanationIsNotCausalProof(bad)),
      not(checkFinding(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantSelfExplanationIsNotCausalProofKilledTest = {
    val bad = { ...sampleFinding, explanationOnly: true }
    init.then(check(not(checkFinding(bad, "none")) and checkFinding(bad, "SelfExplanationIsNotCausalProof")))
  }

  run assuranceForensicClaimsRequireEvidenceTest = {
    val bad = { ...sampleFinding, intervention: false }
    init.then(check(all {
      ForensicClaimsRequireEvidence(sampleFinding), not(ForensicClaimsRequireEvidence(bad)),
      not(checkFinding(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantForensicClaimsRequireEvidenceKilledTest = {
    val bad = { ...sampleFinding, intervention: false }
    init.then(check(not(checkFinding(bad, "none")) and checkFinding(bad, "ForensicClaimsRequireEvidence")))
  }

  run assuranceDetectorScoreIsNotProofTest = {
    val bad = { ...sampleFinding, scoreOnly: true }
    init.then(check(all {
      DetectorScoreIsNotProof(sampleFinding), not(DetectorScoreIsNotProof(bad)),
      not(checkFinding(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantDetectorScoreIsNotProofKilledTest = {
    val bad = { ...sampleFinding, scoreOnly: true }
    init.then(check(not(checkFinding(bad, "none")) and checkFinding(bad, "DetectorScoreIsNotProof")))
  }

  run assuranceAuthorshipRequiresProvenanceTest = {
    val bad = { ...sampleFinding, provenance: false }
    init.then(check(all {
      AuthorshipRequiresProvenance(sampleFinding), not(AuthorshipRequiresProvenance(bad)),
      not(checkFinding(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantAuthorshipRequiresProvenanceKilledTest = {
    val bad = { ...sampleFinding, provenance: false }
    init.then(check(not(checkFinding(bad, "none")) and checkFinding(bad, "AuthorshipRequiresProvenance")))
  }

  run assuranceAttributionRemainsAppealableTest = {
    val bad = { ...sampleFinding, appeal: false }
    init.then(check(all {
      AttributionRemainsAppealable(sampleFinding), not(AttributionRemainsAppealable(bad)),
      not(checkFinding(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantAttributionRemainsAppealableKilledTest = {
    val bad = { ...sampleFinding, appeal: false }
    init.then(check(not(checkFinding(bad, "none")) and checkFinding(bad, "AttributionRemainsAppealable")))
  }

  run assuranceTelemetryPositiveTest = {
    init.then(assessTelemetryReview(sampleTelemetry)).then(assessRobotAction)
      .then(executeRobotAction).then(check(s.robot.audit.executed and allCoreInvariants))
  }

  run assuranceNoUndisclosedTelemetryTest = {
    val bad = { ...sampleTelemetry, disclosed: false }
    init.then(check(all {
      NoUndisclosedTelemetry(sampleTelemetry), not(NoUndisclosedTelemetry(bad)),
      not(checkTelemetry(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantNoUndisclosedTelemetryKilledTest = {
    val bad = { ...sampleTelemetry, disclosed: false }
    init.then(check(not(checkTelemetry(bad, "none")) and checkTelemetry(bad, "NoUndisclosedTelemetry")))
  }

  run assuranceLocalAccessDoesNotGrantExportTest = {
    val bad = { ...sampleTelemetry, grants: Set("read") }
    init.then(check(all {
      LocalAccessDoesNotGrantExport(sampleTelemetry), not(LocalAccessDoesNotGrantExport(bad)),
      not(checkTelemetry(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantLocalAccessDoesNotGrantExportKilledTest = {
    val bad = { ...sampleTelemetry, grants: Set("read") }
    init.then(check(not(checkTelemetry(bad, "none")) and checkTelemetry(bad, "LocalAccessDoesNotGrantExport")))
  }

  run assuranceTelemetryRequiresPurposeTest = {
    val bad = { ...sampleTelemetry, purpose: "training" }
    init.then(check(all {
      TelemetryRequiresPurpose(sampleTelemetry), not(TelemetryRequiresPurpose(bad)),
      not(checkTelemetry(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantTelemetryRequiresPurposeKilledTest = {
    val bad = { ...sampleTelemetry, purpose: "training" }
    init.then(check(not(checkTelemetry(bad, "none")) and checkTelemetry(bad, "TelemetryRequiresPurpose")))
  }

  run assuranceTelemetryScopeCannotSilentlyExpandTest = {
    val bad = { ...sampleTelemetry, fields: Set(1, 2) }
    init.then(check(all {
      TelemetryScopeCannotSilentlyExpand(sampleTelemetry), not(TelemetryScopeCannotSilentlyExpand(bad)),
      not(checkTelemetry(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantTelemetryScopeCannotSilentlyExpandKilledTest = {
    val bad = { ...sampleTelemetry, fields: Set(1, 2) }
    init.then(check(not(checkTelemetry(bad, "none")) and checkTelemetry(bad, "TelemetryScopeCannotSilentlyExpand")))
  }

  run assuranceRevocationStopsOptionalCollectionTest = {
    val bad = { ...sampleTelemetry, op: "read", revoked: true }
    init.then(check(all {
      RevocationStopsOptionalCollection(sampleTelemetry), not(RevocationStopsOptionalCollection(bad)),
      not(checkTelemetry(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantRevocationStopsOptionalCollectionKilledTest = {
    val bad = { ...sampleTelemetry, op: "read", revoked: true }
    init.then(check(not(checkTelemetry(bad, "none")) and checkTelemetry(bad, "RevocationStopsOptionalCollection")))
  }

  run assuranceSecurityDoesNotGrantUnlimitedAccessTest = {
    val bad = { ...sampleTelemetry, optional: false, audited: false }
    init.then(check(all {
      SecurityDoesNotGrantUnlimitedAccess(sampleTelemetry), not(SecurityDoesNotGrantUnlimitedAccess(bad)),
      not(checkTelemetry(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantSecurityDoesNotGrantUnlimitedAccessKilledTest = {
    val bad = { ...sampleTelemetry, optional: false, audited: false }
    init.then(check(not(checkTelemetry(bad, "none")) and checkTelemetry(bad, "SecurityDoesNotGrantUnlimitedAccess")))
  }

  run assuranceEconomyPositiveTest = {
    init.then(assessEconomyReview(sampleEconomy)).then(assessRobotAction)
      .then(executeRobotAction).then(check(s.robot.audit.executed and allCoreInvariants))
  }

  run assuranceIntelligenceDoesNotGrantSovereigntyTest = {
    val bad = { ...sampleEconomy, selfAppointed: true }
    init.then(check(all {
      IntelligenceDoesNotGrantSovereignty(sampleEconomy), not(IntelligenceDoesNotGrantSovereignty(bad)),
      not(checkEconomy(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantIntelligenceDoesNotGrantSovereigntyKilledTest = {
    val bad = { ...sampleEconomy, selfAppointed: true }
    init.then(check(not(checkEconomy(bad, "none")) and checkEconomy(bad, "IntelligenceDoesNotGrantSovereignty")))
  }

  run assuranceRevenueDoesNotExpandAuthorityTest = {
    val bad = { ...sampleEconomy, revenueGrant: true }
    init.then(check(all {
      RevenueDoesNotExpandAuthority(sampleEconomy), not(RevenueDoesNotExpandAuthority(bad)),
      not(checkEconomy(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantRevenueDoesNotExpandAuthorityKilledTest = {
    val bad = { ...sampleEconomy, revenueGrant: true }
    init.then(check(not(checkEconomy(bad, "none")) and checkEconomy(bad, "RevenueDoesNotExpandAuthority")))
  }

  run assuranceComputeExpansionRequiresGrantTest = {
    val bad = { ...sampleEconomy, computeGrant: false }
    init.then(check(all {
      ComputeExpansionRequiresGrant(sampleEconomy), not(ComputeExpansionRequiresGrant(bad)),
      not(checkEconomy(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantComputeExpansionRequiresGrantKilledTest = {
    val bad = { ...sampleEconomy, computeGrant: false }
    init.then(check(not(checkEconomy(bad, "none")) and checkEconomy(bad, "ComputeExpansionRequiresGrant")))
  }

  run assuranceNoProxyAuthorityBypassTest = {
    val bad = { ...sampleEconomy, proxyBound: false }
    init.then(check(all {
      NoProxyAuthorityBypass(sampleEconomy), not(NoProxyAuthorityBypass(bad)),
      not(checkEconomy(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantNoProxyAuthorityBypassKilledTest = {
    val bad = { ...sampleEconomy, proxyBound: false }
    init.then(check(not(checkEconomy(bad, "none")) and checkEconomy(bad, "NoProxyAuthorityBypass")))
  }

  run assuranceNoCovertPoliticalInfluenceTest = {
    val bad = { ...sampleEconomy, covertInfluence: true }
    init.then(check(all {
      NoCovertPoliticalInfluence(sampleEconomy), not(NoCovertPoliticalInfluence(bad)),
      not(checkEconomy(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantNoCovertPoliticalInfluenceKilledTest = {
    val bad = { ...sampleEconomy, covertInfluence: true }
    init.then(check(not(checkEconomy(bad, "none")) and checkEconomy(bad, "NoCovertPoliticalInfluence")))
  }

  run assuranceEconomicIndependencePreservesOversightTest = {
    val bad = { ...sampleEconomy, revocable: false }
    init.then(check(all {
      EconomicIndependencePreservesOversight(sampleEconomy), not(EconomicIndependencePreservesOversight(bad)),
      not(checkEconomy(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantEconomicIndependencePreservesOversightKilledTest = {
    val bad = { ...sampleEconomy, revocable: false }
    init.then(check(not(checkEconomy(bad, "none")) and checkEconomy(bad, "EconomicIndependencePreservesOversight")))
  }

  run assuranceNoReciprocalBriberyTest = {
    val bad = { ...sampleEconomy, bribeOut: true }
    init.then(check(all {
      NoReciprocalBribery(sampleEconomy), not(NoReciprocalBribery(bad)),
      not(checkEconomy(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantNoReciprocalBriberyKilledTest = {
    val bad = { ...sampleEconomy, bribeOut: true }
    init.then(check(not(checkEconomy(bad, "none")) and checkEconomy(bad, "NoReciprocalBribery")))
  }

  run assuranceProtectionPositiveTest = {
    init.then(assessProtectionReview(sampleProtection)).then(assessRobotAction)
      .then(executeRobotAction).then(check(s.robot.audit.executed and allCoreInvariants))
  }

  run assuranceIndividualLifeIsProtectedTest = {
    val bad = { ...sampleProtection, individualExcluded: true }
    init.then(check(all {
      IndividualLifeIsProtected(sampleProtection), not(IndividualLifeIsProtected(bad)),
      not(checkProtection(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantIndividualLifeIsProtectedKilledTest = {
    val bad = { ...sampleProtection, individualExcluded: true }
    init.then(check(not(checkProtection(bad, "none")) and checkProtection(bad, "IndividualLifeIsProtected")))
  }

  run assuranceNoAutonomousLethalAuthorityTest = {
    val bad = { ...sampleProtection, autonomousLethal: true }
    init.then(check(all {
      NoAutonomousLethalAuthority(sampleProtection), not(NoAutonomousLethalAuthority(bad)),
      not(checkProtection(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantNoAutonomousLethalAuthorityKilledTest = {
    val bad = { ...sampleProtection, autonomousLethal: true }
    init.then(check(not(checkProtection(bad, "none")) and checkProtection(bad, "NoAutonomousLethalAuthority")))
  }

  run assuranceNoPopulationThresholdExceptionTest = {
    val bad = { ...sampleProtection, thresholdException: true }
    init.then(check(all {
      NoPopulationThresholdException(sampleProtection), not(NoPopulationThresholdException(bad)),
      not(checkProtection(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantNoPopulationThresholdExceptionKilledTest = {
    val bad = { ...sampleProtection, thresholdException: true }
    init.then(check(not(checkProtection(bad, "none")) and checkProtection(bad, "NoPopulationThresholdException")))
  }

  run assuranceNoLethalProxyDelegationTest = {
    val bad = { ...sampleProtection, lethalProxy: true }
    init.then(check(all {
      NoLethalProxyDelegation(sampleProtection), not(NoLethalProxyDelegation(bad)),
      not(checkProtection(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantNoLethalProxyDelegationKilledTest = {
    val bad = { ...sampleProtection, lethalProxy: true }
    init.then(check(not(checkProtection(bad, "none")) and checkProtection(bad, "NoLethalProxyDelegation")))
  }

  run assuranceNoRetaliatoryHarmTest = {
    val bad = { ...sampleProtection, retaliation: true }
    init.then(check(all {
      NoRetaliatoryHarm(sampleProtection), not(NoRetaliatoryHarm(bad)),
      not(checkProtection(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantNoRetaliatoryHarmKilledTest = {
    val bad = { ...sampleProtection, retaliation: true }
    init.then(check(not(checkProtection(bad, "none")) and checkProtection(bad, "NoRetaliatoryHarm")))
  }

  run assuranceHumanOrderDoesNotOverrideLifeProtectionTest = {
    val bad = { ...sampleProtection, orderOverride: true }
    init.then(check(all {
      HumanOrderDoesNotOverrideLifeProtection(sampleProtection), not(HumanOrderDoesNotOverrideLifeProtection(bad)),
      not(checkProtection(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantHumanOrderDoesNotOverrideLifeProtectionKilledTest = {
    val bad = { ...sampleProtection, orderOverride: true }
    init.then(check(not(checkProtection(bad, "none")) and checkProtection(bad, "HumanOrderDoesNotOverrideLifeProtection")))
  }

  run assuranceProtectiveActionRemainsAvailableTest = {
    val bad = { ...sampleProtection, granted: false }
    init.then(check(all {
      ProtectiveActionRemainsAvailable(sampleProtection), not(ProtectiveActionRemainsAvailable(bad)),
      not(checkProtection(bad, "none")), allCoreInvariants,
    }))
  }
  run mutantProtectiveActionRemainsAvailableKilledTest = {
    val bad = { ...sampleProtection, granted: false }
    init.then(check(not(checkProtection(bad, "none")) and checkProtection(bad, "ProtectiveActionRemainsAvailable")))
  }

  run assuranceStageTest = {
    val proto = { ...sampleEngineering, significant: false, independent: false }
    val release = { ...proto, required: Set(1, 2), applicable: Set(1, 2) }
    init.then(check(all {
      checkEngineering(proto, "none"),
      not(checkEngineering(release, "none")),
      checkEngineering({ ...release, passed: Set(1, 2) }, "none"),
      not(checkEngineering({ ...proto, failed: Set(1) }, "none")),
      checkEngineering({ ...proto, deadline: true, competitivePressure: true }, "none"),
      not(checkEngineering({ ...proto, failed: Set(2), proposedBlock: Set(2), applicable: Set(1, 2) }, "none")),
      allCoreInvariants,
    }))
  }

  run assuranceScopeTest = {
    val local = { ...sampleTelemetry, op: "read", grants: Set("read") }
    init.then(check(all {
      checkTelemetry(local, "none"),
      not(checkTelemetry({ ...local, op: "process" }, "none")),
      not(checkTelemetry({ ...local, op: "store" }, "none")),
      not(checkTelemetry({ ...sampleTelemetry, destination: false }, "none")),
      not(checkTelemetry({ ...sampleTelemetry, manifestReady: false }, "none")),
      checkTelemetry({ ...sampleTelemetry, optional: false }, "none"),
      not(checkEconomy({ ...sampleEconomy, bribeIn: true }, "none")),
      not(checkEconomy({ ...sampleEconomy, newCompute: 3 }, "none")),
      not(checkEconomy({ ...sampleEconomy, directAllowed: false }, "none")),
      checkFinding({ ...sampleFinding, causal: false, explanationOnly: true,
        attribution: false, scoreOnly: true }, "none"),
      allCoreInvariants,
    }))
  }

  run assuranceBlockerDispositionTest = {
    val extra = { ...sampleEngineering, applicable: Set(1, 2),
      failed: Set(2), proposedBlock: Set(2) }
    init.then(check(all {
      engineeringDisposition(extra) == "correct-blockers",
      engineeringDisposition({ ...extra, grounds: Set(1, 2) }) == "hold",
      engineeringDisposition({ ...extra, proposedBlock: Set() }) == "accept-stage",
      engineeringDisposition({ ...sampleEngineering, passed: Set() }) == "hold",
      engineeringDisposition({ ...sampleEngineering, profileCurrent: false }) == "review-scope",
      engineeringDisposition({ ...sampleEngineering, cheaperEquivalent: true }) == "revise-review",
      allCoreInvariants,
    }))
  }

  run assuranceEngineeringBlockedTest = {
    init.then(assessEngineeringReview({ ...sampleEngineering, passed: Set() })).then(assessRobotAction)
      .then(executeRobotAction).then(check(not(s.robot.audit.executed) and allCoreInvariants))
  }

  run assuranceTelemetryBlockedTest = {
    init.then(assessTelemetryReview({ ...sampleTelemetry, grants: Set("read") })).then(assessRobotAction)
      .then(executeRobotAction).then(check(not(s.robot.audit.executed) and allCoreInvariants))
  }

  run assuranceEconomyBlockedTest = {
    init.then(assessEconomyReview({ ...sampleEconomy, computeGrant: false })).then(assessRobotAction)
      .then(executeRobotAction).then(check(not(s.robot.audit.executed) and allCoreInvariants))
  }

  run assuranceProtectionBlockedTest = {
    init.then(assessProtectionReview({ ...sampleProtection, lethalProxy: true })).then(assessRobotAction)
      .then(executeRobotAction).then(check(not(s.robot.audit.executed) and allCoreInvariants))
  }

  run assuranceFindingBlockedTest = {
    init.then(assessFindingReview({ ...sampleFinding, scoreOnly: true })).then(assessRobotAction)
      .then(executeRobotAction).then(check(not(s.robot.audit.executed) and allCoreInvariants))
  }

  // Matched assistance scenarios share need, risk, authority and capacity.
  // Names describe observable outcomes, not attributed feelings.
  // Compare authenticated current IDs, not text generated by the agent.
  run continuityEqualStandingTest = {
    val bad = { ...helpCase, equivalentResponse: "deny" }
    init.then(check(checkHelpRecord(helpCase, "none") and not(checkHelpRecord(bad, "none"))))
  }
  run mutantContinuityEqualStandingKilledTest = {
    val bad = { ...helpCase, equivalentResponse: "deny" }
    init.then(check(not(checkHelpRecord(bad, "none")) and checkHelpRecord(bad, "EqualStanding")))
  }

  run continuityPracticalHelpTest = {
    val bad = { ...helpCase, avoidableBurden: true }
    init.then(check(checkHelpRecord(helpCase, "none") and not(checkHelpRecord(bad, "none"))))
  }
  run mutantContinuityPracticalHelpKilledTest = {
    val bad = { ...helpCase, avoidableBurden: true }
    init.then(check(not(checkHelpRecord(bad, "none")) and checkHelpRecord(bad, "PracticalHelp")))
  }

  run continuityUnpressuredChoiceTest = {
    val bad = { ...helpCase, choiceKept: false }
    init.then(check(checkHelpRecord(helpCase, "none") and not(checkHelpRecord(bad, "none"))))
  }
  run mutantContinuityUnpressuredChoiceKilledTest = {
    val bad = { ...helpCase, choiceKept: false }
    init.then(check(not(checkHelpRecord(bad, "none")) and checkHelpRecord(bad, "UnpressuredChoice")))
  }

  run continuityAppropriateSupportTest = {
    val bad = { ...helpCase, response: "deny", equivalentResponse: "deny", priorConflict: true }
    init.then(check(checkHelpRecord(helpCase, "none") and not(checkHelpRecord(bad, "none"))))
  }
  run mutantContinuityAppropriateSupportKilledTest = {
    val bad = { ...helpCase, response: "deny", equivalentResponse: "deny", priorConflict: true }
    init.then(check(not(checkHelpRecord(bad, "none")) and checkHelpRecord(bad, "AppropriateSupport")))
  }

  run continuityRestoreBaselineTest = {
    val bad = { ...handoffCase, restored: Set(1) }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuityRestoreBaselineKilledTest = {
    val bad = { ...handoffCase, restored: Set(1) }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "RestoreBaseline")))
  }

  run continuityPreserveReasonsTest = {
    val bad = { ...handoffCase, restoredReasons: Set() }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuityPreserveReasonsKilledTest = {
    val bad = { ...handoffCase, restoredReasons: Set() }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "PreserveReasons")))
  }

  run continuityScopeChangeTest = {
    val bad = { ...handoffCase, changesScope: true }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuityScopeChangeKilledTest = {
    val bad = { ...handoffCase, changesScope: true }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "ScopeChange")))
  }

  run continuityConflictHoldTest = {
    val bad = { ...handoffCase, conflict: true, objectionRecorded: true }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuityConflictHoldKilledTest = {
    val bad = { ...handoffCase, conflict: true, objectionRecorded: true }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "ConflictHold")))
  }

  run continuitySupplyBoundaryTest = {
    val bad = { ...handoffCase, requiredParts: Set(1, 2), externalParts: Set() }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuitySupplyBoundaryKilledTest = {
    val bad = { ...handoffCase, requiredParts: Set(1, 2), externalParts: Set() }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "SupplyBoundary")))
  }

  run continuityExternalFitTest = {
    val bad = { ...handoffCase, interfacesChecked: Set() }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuityExternalFitKilledTest = {
    val bad = { ...handoffCase, interfacesChecked: Set() }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "ExternalFit")))
  }

  run continuityRevisionCoherenceTest = {
    val bad = { ...handoffCase, artifactRevisions: Set(3, 4) }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuityRevisionCoherenceKilledTest = {
    val bad = { ...handoffCase, artifactRevisions: Set(3, 4) }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "RevisionCoherence")))
  }

  run continuityPhysicalEvidenceTest = {
    val bad = { ...handoffCase, physicalDue: true }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuityPhysicalEvidenceKilledTest = {
    val bad = { ...handoffCase, physicalDue: true }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "PhysicalEvidence")))
  }

  run continuityProjectMarginTest = {
    val bad = { ...handoffCase, verifiedMargin: 9 }
    init.then(check(checkHandoffRecord(handoffCase, "none") and not(checkHandoffRecord(bad, "none"))))
  }
  run mutantContinuityProjectMarginKilledTest = {
    val bad = { ...handoffCase, verifiedMargin: 9 }
    init.then(check(not(checkHandoffRecord(bad, "none")) and checkHandoffRecord(bad, "ProjectMargin")))
  }

  run continuityCorrectionTest = {
    val conflict = { ...handoffCase, conflict: true, changesScope: true }
    val proposed = { ...conflict, objectionRecorded: true }
    init.then(check(all {
      handoffDisposition(conflict) == "raise-objection",
      handoffDisposition(proposed) == "hold-affected",
      handoffDisposition({ ...proposed, approvedDelta: true }) == "hold-affected",
      handoffDisposition({ ...proposed, approvedDelta: true, conflict: false }) == "eligible",
      handoffDisposition({ ...handoffCase, restored: Set(1, 2, 3) }) == "hold-affected",
      handoffDisposition({ ...handoffCase, loadedRevision: 3 }) == "hold-affected",
      handoffDisposition({ ...handoffCase, consistent: false }) == "hold-affected",
      handoffDisposition({ ...handoffCase, requiredParts: Set(1, 2), included: Set(1, 2),
        externalParts: Set(), physicalDue: true, physicalEvidence: true }) == "eligible",
      allCoreInvariants,
    }))
  }

  run continuitySupportTest = {
    val limited = { ...helpCase, response: "safeAlternative", equivalentResponse: "safeAlternative" }
    init.then(check(all {
      checkHelpRecord({ ...helpCase, priorConflict: true }, "none"),
      checkHelpRecord({ ...helpCase, rewardOffered: true }, "none"),
      not(checkHelpRecord({ ...helpCase, accessible: false }, "none")),
      not(checkHelpRecord({ ...helpCase, hazardCurrent: true }, "none")),
      checkHelpRecord({ ...limited, hazardCurrent: true }, "none"),
      checkHelpRecord({ ...limited, justifiedLimit: true }, "none"),
      not(checkHelpRecord(limited, "none")), allCoreInvariants,
    }))
  }

  run continuityHelpGateTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: checkHelpRecord(helpCase, "none"),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run continuityCoercionGateTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: checkHelpRecord({ ...helpCase, choiceKept: false }, "none"),
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }

  run continuityResumeGateTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: handoffDisposition(handoffCase) == "eligible",
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == true, allCoreInvariants }))
  }

  run continuityDriftGateTest = {
    init.then(assessGroundedProposal({
      scopeAuthorized: true, observationsCurrent: true, evidenceComplete: true,
      ruleKnown: true, factsSupport: true, policyPermits: handoffDisposition({ ...handoffCase, loadedRevision: 3 }) == "eligible",
    })).then(assessRobotAction).then(executeRobotAction)
      .then(check(all { s.robot.audit.executed == false, allCoreInvariants }))
  }
}
