# Progresso constitucional

Gerado por `python3 scripts/progress.py`; edição fixada em `sources/manifest.json`.

| Medida | Quantidade |
| --- | ---: |
| Artigos com texto integral representado em Lean | 424 / 424 |
| Artigos com algum modelo semântico parcial | 53 / 424 |
| Artigos declarados semanticamente completos | 0 |
| Teoremas nomeados escritos nos módulos semânticos | 570 |
| Cenários Lean positivos e negativos | 1584 |

A contagem de teoremas exclui auxiliares gerados pelo compilador e provas de
contagem do texto; não mede completude jurídica. Todos os modelos semânticos
estão sujeitos às [hipóteses e limitações documentadas](docs/SEMANTICA.md).

## Próximos passos

1. Aprofundar os arts. 59–69, incluindo iniciativa reservada, veto parcial e rejeição seletiva de emendas.
2. Aprofundar os conceitos e deveres dos arts. 1º–5º; ampliar nacionalidade e direitos políticos.
3. Ampliar artigo a artigo, preservando o ADCT e as regras de transição.
4. Depois da Constituição, avançar no restante da esfera federal da fonte.

## Modelos e evidências

| Artigo permanente | Recorte modelado | Provas |
| --- | --- | --- |
| 1 | vocabulário dos cinco fundamentos e requisitos abstratos das rotas de exercício popular | [`republican_foundations_complete`](Leis/Constitution/Foundations.lean#L23); [`every_art1_foundation_required`](Leis/Constitution/Foundations.lean#L35); [`denial_of_dignity_blocks_art1_commitments`](Leis/Constitution/Foundations.lean#L39); [`popular_representation_requires_election`](Leis/Constitution/Foundations.lean#L64) |
| 2 | três Poderes e recorte relacional de independência sem subordinação hierárquica | [`union_powers_complete`](Leis/Constitution/Foundations.lean#L76); [`executive_cannot_hierarchically_subordinate_judiciary`](Leis/Constitution/Foundations.lean#L96); [`modeled_independence_compatible_with_authorized_control`](Leis/Constitution/Foundations.lean#L101) |
| 3 | vocabulário dos objetivos e distinção entre compromisso programático e resultado alcançado | [`fundamental_objectives_complete`](Leis/Constitution/Foundations.lean#L118); [`art3_requires_pursuit_of_each_objective`](Leis/Constitution/Foundations.lean#L133); [`programmatic_commitment_does_not_assert_achievement`](Leis/Constitution/Foundations.lean#L138) |
| 4 | vocabulário dos dez princípios e dimensões do compromisso de integração latino-americana | [`international_principles_complete`](Leis/Constitution/Foundations.lean#L161); [`art4_requires_human_rights_commitment`](Leis/Constitution/Foundations.lean#L173); [`economic_integration_alone_is_insufficient`](Leis/Constitution/Foundations.lean#L196) |
| 5 | incisos XI, XVI, XIX, XXXIX, XL e XLVII: domicílio, reunião, associações e garantias penais; XXI e LXVIII–LXXIV, LXXVI–LXXVII: remédios e garantias específicas de gratuidade; XLIX–L, LXI–LXVII e LXXV: integridade, prisão, soltura e indenização; XXXV, XXXVII, LI–LX e LXXVIII: acesso, extradição e garantias processuais; XXXVIII e XLI–XLVI: júri, restrições penais e sucessão patrimonial; § 3º: histórico de quatro turnos qualificados de tratados de direitos humanos, com identidade de texto; XXII–XXVI e XXX–XXXI: propriedade, desapropriação geral, requisição, pequena propriedade rural e sucessão; II–III, VI–IX, XIII, XV, XVII–XVIII e XX: liberdades individuais e associativas; IV–V, X, XII, XIV, XXXIII–XXXIV e LXXIX: expressão, informação, privacidade e dados; XXVII–XXIX e XXXII: direitos autorais, propriedade industrial e consumidor; XXXVI e XLVIII: segurança jurídica e cadastro de separação penal; caput, I e §§ 1º, 2º e 4º: igualdade, âmbito pessoal, aplicação, catálogo aberto e TPI | [`judicial_entry_alone_requires_daytime`](Leis/Constitution/FundamentalRights.lean#L32); [`unconsented_entry_without_any_exception_blocked`](Leis/Constitution/FundamentalRights.lean#L41); [`armed_meeting_not_covered_by_XVI`](Leis/Constitution/FundamentalRights.lean#L63); [`provisional_decision_cannot_dissolve`](Leis/Constitution/FundamentalRights.lean#L92); [`later_definition_cannot_create_crime`](Leis/Constitution/FundamentalRights.lean#L111); [`harmful_retroactivity_blocked`](Leis/Constitution/FundamentalRights.lean#L131); [`war_does_not_allow_cruel_penalty`](Leis/Constitution/FundamentalRights.lean#L163); [`threatened_locomotion_coercion_suffices_for_HC`](Leis/Constitution/ConstitutionalRemedies.lean#L27); [`HD_does_not_cover_only_third_party_information`](Leis/Constitution/ConstitutionalRemedies.lean#L61); [`HC_coverage_excludes_security_writ`](Leis/Constitution/ConstitutionalRemedies.lean#L98); [`HD_coverage_excludes_security_writ`](Leis/Constitution/ConstitutionalRemedies.lean#L102); [`collective_security_writ_independent_of_member_authorization`](Leis/Constitution/ConstitutionalRemedies.lean#L154); [`collective_security_writ_can_protect_subset`](Leis/Constitution/ConstitutionalRemedies.lean#L160); [`association_under_one_year_lacks_collective_writ_standing`](Leis/Constitution/ConstitutionalRemedies.lean#L166); [`general_associational_representation_needs_express_authorization`](Leis/Constitution/ConstitutionalRemedies.lean#L170); [`missing_norm_alone_insufficient_for_injunction`](Leis/Constitution/ConstitutionalRemedies.lean#L192); [`popular_action_requires_citizen_standing`](Leis/Constitution/ConstitutionalRemedies.lean#L218); [`HC_free_without_resource_insufficiency_proof`](Leis/Constitution/ConstitutionalRemedies.lean#L252); [`popular_action_bad_faith_removes_specific_fee_exemption`](Leis/Constitution/ConstitutionalRemedies.lean#L258); [`judicial_arrest_alone_requires_all_order_guarantees`](Leis/Constitution/CustodyGuarantees.lean#L29); [`family_notice_does_not_replace_judicial_notice`](Leis/Constitution/CustodyGuarantees.lean#L52); [`rights_information_does_not_replace_lawyer_assistance`](Leis/Constitution/CustodyGuarantees.lean#L81); [`physical_integrity_does_not_replace_moral_integrity`](Leis/Constitution/CustodyGuarantees.lean#L107); [`known_unlawful_custody_cannot_await_later_release`](Leis/Constitution/CustodyGuarantees.lean#L121); [`applicable_provisional_freedom_excludes_continued_custody`](Leis/Constitution/CustodyGuarantees.lean#L135); [`literal_deposit_exception_not_sufficient_for_applicable_custody`](Leis/Constitution/CustodyGuarantees.lean#L170); [`civil_debt_custody_requires_qualified_maintenance_default`](Leis/Constitution/CustodyGuarantees.lean#L174); [`excessive_sentence_custody_compensation_does_not_require_wrongful_conviction`](Leis/Constitution/CustodyGuarantees.lean#L198); [`native_brazilian_extradition_bar_has_no_drug_exception`](Leis/Constitution/ProceduralGuarantees.lean#L33); [`foreign_political_extradition_blocked`](Leis/Constitution/ProceduralGuarantees.lean#L41); [`sentencing_requires_competent_authority`](Leis/Constitution/ProceduralGuarantees.lean#L71); [`property_deprivation_requires_due_process`](Leis/Constitution/ProceduralGuarantees.lean#L75); [`administrative_litigant_has_defense_guarantees`](Leis/Constitution/ProceduralGuarantees.lean#L79); [`illicit_evidence_cannot_be_admitted_under_LVI`](Leis/Constitution/ProceduralGuarantees.lean#L93); [`judicial_arrest_ground_does_not_establish_guilt`](Leis/Constitution/ProceduralGuarantees.lean#L107); [`civil_identification_blocks_criminal_identification_without_legal_exception`](Leis/Constitution/ProceduralGuarantees.lean#L123); [`subsidiary_private_action_needs_public_action_deadline_failure`](Leis/Constitution/ProceduralGuarantees.lean#L137); [`statutory_secrecy_without_constitutional_ground_insufficient`](Leis/Constitution/ProceduralGuarantees.lean#L152); [`threatened_right_cannot_be_legislatively_excluded_from_review`](Leis/Constitution/ProceduralGuarantees.lean#L165); [`celerity_means_do_not_replace_reasonable_duration`](Leis/Constitution/ProceduralGuarantees.lean#L185); [`jury_sovereignty_does_not_replace_ballot_secrecy`](Leis/Constitution/CriminalGuarantees.lean#L28); [`discrimination_punishment_duty_does_not_supply_prior_crime_definition`](Leis/Constitution/CriminalGuarantees.lean#L43); [`listed_special_crime_cannot_receive_bail`](Leis/Constitution/CriminalGuarantees.lean#L104); [`racism_class_requires_no_prescription`](Leis/Constitution/CriminalGuarantees.lean#L110); [`overlapping_crime_classes_accumulate_restrictions`](Leis/Constitution/CriminalGuarantees.lean#L115); [`constitutional_bail_bar_compatible_with_qualified_provisional_freedom`](Leis/Constitution/CriminalGuarantees.lean#L124); [`omission_role_requires_ability_to_prevent`](Leis/Constitution/CriminalGuarantees.lean#L146); [`personal_penalty_cannot_pass_to_distinct_successor`](Leis/Constitution/CriminalGuarantees.lean#L159); [`successor_without_transferred_property_has_no_positive_execution`](Leis/Constitution/CriminalGuarantees.lean#L181); [`successor_budget_cannot_be_reused_for_each_execution`](Leis/Constitution/CriminalGuarantees.lean#L188); [`positive_successor_reparation_requires_legal_extension`](Leis/Constitution/CriminalGuarantees.lean#L196); [`general_penalty_law_does_not_replace_individual_assessment`](Leis/Constitution/CriminalGuarantees.lean#L210); [`treaty_step_preserves_procedure_invariant`](Leis/Constitution/HumanRightsTreaties.lean#L85); [`treaty_history_preserves_procedure_invariant`](Leis/Constitution/HumanRightsTreaties.lean#L120); [`completed_human_rights_treaty_history_has_qualified_approval`](Leis/Constitution/HumanRightsTreaties.lean#L127); [`qualified_treaty_has_exactly_four_rounds`](Leis/Constitution/HumanRightsTreaties.lean#L133); [`treaty_different_senate_text_cannot_be_reachable`](Leis/Constitution/HumanRightsTreaties.lean#L153); [`qualified_treaty_every_round_has_attendance`](Leis/Constitution/HumanRightsTreaties.lean#L160); [`qualified_treaty_records_two_distinct_turns`](Leis/Constitution/HumanRightsTreaties.lean#L169); [`completed_treaty_history_has_no_further_voting_step`](Leis/Constitution/HumanRightsTreaties.lean#L180); [`non_human_rights_subject_cannot_gain_qualified_treaty_approval`](Leis/Constitution/HumanRightsTreaties.lean#L187); [`qualified_votes_alone_do_not_establish_domestic_treaty_equivalence`](Leis/Constitution/HumanRightsTreaties.lean#L205); [`social_function_duty_does_not_replace_property_guarantee`](Leis/Constitution/PropertyGuarantees.lean#L20); [`general_expropriation_requires_payment_before_ownership_transfer`](Leis/Constitution/PropertyGuarantees.lean#L61); [`general_expropriation_does_not_accept_bonds_as_money`](Leis/Constitution/PropertyGuarantees.lean#L65); [`general_expropriation_cannot_underpay_certified_just_amount`](Leis/Constitution/PropertyGuarantees.lean#L72); [`special_regime_not_established_by_general_expropriation_check`](Leis/Constitution/PropertyGuarantees.lean#L80); [`public_danger_does_not_replace_requisition_competence`](Leis/Constitution/PropertyGuarantees.lean#L113); [`damaging_requisition_cannot_omit_compensation_guarantee`](Leis/Constitution/PropertyGuarantees.lean#L117); [`small_rural_protection_does_not_require_residence`](Leis/Constitution/PropertyGuarantees.lean#L145); [`protected_small_rural_property_cannot_be_seized`](Leis/Constitution/PropertyGuarantees.lean#L149); [`more_favorable_personal_succession_law_displaces_brazilian_default`](Leis/Constitution/PropertyGuarantees.lean#L207); [`unassessed_favorability_does_not_establish_succession_choice`](Leis/Constitution/PropertyGuarantees.lean#L214); [`compelled_omission_also_needs_legal_basis`](Leis/Constitution/FundamentalFreedoms.lean#L19); [`absence_of_torture_does_not_excuse_degrading_treatment`](Leis/Constitution/FundamentalFreedoms.lean#L29); [`freedom_of_belief_does_not_replace_freedom_of_conscience`](Leis/Constitution/FundamentalFreedoms.lean#L50); [`accepting_legal_alternative_blocks_belief_deprivation`](Leis/Constitution/FundamentalFreedoms.lean#L90); [`alternative_without_legal_basis_cannot_support_belief_deprivation`](Leis/Constitution/FundamentalFreedoms.lean#L97); [`artistic_activity_cannot_require_expression_license`](Leis/Constitution/FundamentalFreedoms.lean#L121); [`profession_with_applicable_qualifications_requires_them`](Leis/Constitution/FundamentalFreedoms.lean#L134); [`lawful_label_does_not_save_paramilitary_association`](Leis/Constitution/FundamentalFreedoms.lean#L164); [`cooperative_legal_form_does_not_authorize_prior_state_permission`](Leis/Constitution/FundamentalFreedoms.lean#L194); [`voluntary_joining_does_not_allow_compulsory_remaining`](Leis/Constitution/FundamentalFreedoms.lean#L204); [`proportionate_reply_does_not_replace_due_compensation`](Leis/Constitution/InformationPrivacy.lean#L33); [`compensation_does_not_replace_due_reply`](Leis/Constitution/InformationPrivacy.lean#L36); [`honor_protection_does_not_replace_image_protection`](Leis/Constitution/InformationPrivacy.lean#L55); [`judicial_order_alone_does_not_supply_criminal_interception_purpose`](Leis/Constitution/InformationPrivacy.lean#L86); [`criminal_investigation_does_not_replace_judicial_order`](Leis/Constitution/InformationPrivacy.lean#L91); [`judicial_interception_still_requires_statutory_form`](Leis/Constitution/InformationPrivacy.lean#L97); [`identified_expression_compatible_with_professional_source_secrecy`](Leis/Constitution/InformationPrivacy.lean#L115); [`public_information_duty_independent_of_interest_kind`](Leis/Constitution/InformationPrivacy.lean#L158); [`indispensable_security_secrecy_blocks_specified_disclosure_duty`](Leis/Constitution/InformationPrivacy.lean#L163); [`response_after_legal_deadline_not_timely`](Leis/Constitution/InformationPrivacy.lean#L171); [`personal_situation_certificate_has_independent_fee_guarantee`](Leis/Constitution/InformationPrivacy.lean#L205); [`digital_data_protection_does_not_replace_non_digital_protection`](Leis/Constitution/InformationPrivacy.lean#L218); [`publication_right_does_not_replace_reproduction_right`](Leis/Constitution/CreativeEconomicRights.lean#L26); [`inherited_economic_right_window_excludes_first_instant_after_term`](Leis/Constitution/CreativeEconomicRights.lean#L50); [`inherited_economic_right_window_excludes_before_start`](Leis/Constitution/CreativeEconomicRights.lean#L55); [`unestablished_succession_cannot_support_heir_economic_right_claim`](Leis/Constitution/CreativeEconomicRights.lean#L61); [`sports_context_does_not_remove_image_and_voice_guarantees`](Leis/Constitution/CreativeEconomicRights.lean#L92); [`qualified_interpreter_cannot_be_denied_exploitation_oversight`](Leis/Constitution/CreativeEconomicRights.lean#L118); [`industrial_policy_cannot_omit_social_interest`](Leis/Constitution/CreativeEconomicRights.lean#L144); [`unlimited_industrial_invention_privilege_fails_temporary_requirement`](Leis/Constitution/CreativeEconomicRights.lean#L172); [`industrial_invention_temporary_privilege_has_finite_end`](Leis/Constitution/CreativeEconomicRights.lean#L177); [`legal_form_alone_does_not_replace_state_consumer_defense_promotion`](Leis/Constitution/CreativeEconomicRights.lean#L193); [`protected_position_cannot_be_prejudiced_by_new_law`](Leis/Constitution/LegalCertaintyCustody.lean#L36); [`one_protected_position_cannot_compensate_harm_to_another`](Leis/Constitution/LegalCertaintyCustody.lean#L41); [`legal_certainty_checks_accumulate`](Leis/Constitution/LegalCertaintyCustody.lean#L49); [`incompatible_penal_groups_require_distinct_establishments`](Leis/Constitution/LegalCertaintyCustody.lean#L86); [`removing_penal_placements_preserves_separation`](Leis/Constitution/LegalCertaintyCustody.lean#L94); [`adding_penal_placement_requires_compatibility_with_existing_roster`](Leis/Constitution/LegalCertaintyCustody.lean#L103); [`art5_core_rights_catalogue_complete`](Leis/Constitution/RightsFramework.lean#L20); [`established_person_protection_includes_every_core_right`](Leis/Constitution/RightsFramework.lean#L66); [`nonresident_foreigner_can_have_established_fundamental_protection_scope`](Leis/Constitution/RightsFramework.lean#L55); [`equality_in_rights_does_not_excuse_unjustified_unequal_obligations`](Leis/Constitution/RightsFramework.lean#L90); [`immediate_applicability_compatible_with_need_for_regulation`](Leis/Constitution/RightsFramework.lean#L106); [`need_for_regulation_does_not_remove_immediate_applicability_requirement`](Leis/Constitution/RightsFramework.lean#L109); [`principle_derived_fundamental_right_cannot_be_excluded_solely_for_not_being_written`](Leis/Constitution/RightsFramework.lean#L144); [`treaty_not_binding_brazil_does_not_establish_this_open_catalogue_basis`](Leis/Constitution/RightsFramework.lean#L147); [`ICC_jurisdiction_recognition_does_not_negate_native_extradition_bar`](Leis/Constitution/RightsFramework.lean#L167) |
| 6 | catálogo de direitos sociais e requisitos do programa permanente de renda básica familiar; execução e acesso regulamentado pendentes | [`social_rights_catalog_complete`](Leis/Constitution/SocialCollectiveRights.lean#L30); [`art6_catalog_requires_housing_recognition`](Leis/Constitution/SocialCollectiveRights.lean#L40); [`temporary_income_program_does_not_meet_permanence`](Leis/Constitution/SocialCollectiveRights.lean#L67) |
| 7 | jornada e repouso com EC 141; recortes de salário, adicional noturno, horas extras, férias, licença-maternidade, aviso, infância, acidentes, menores e extensão doméstica | [`ec141_final_limit_starts_at_final_deadline`](Leis/Constitution/EC141WorkTime.lean#L39); [`ec141_weekly_limits_do_not_increase`](Leis/Constitution/EC141WorkTime.lean#L46); [`public_employee_not_exempt_under_ec141_article8`](Leis/Constitution/EC141WorkTime.lean#L82); [`collective_time_rule_prevents_ec141_exemption`](Leis/Constitution/EC141WorkTime.lean#L87); [`ec141_public_contract_cannot_defer_beyond_year`](Leis/Constitution/EC141WorkTime.lean#L116); [`ec141_addendum_stops_contract_deferral`](Leis/Constitution/EC141WorkTime.lean#L123); [`already_shorter_schedule_has_no_proportional_reduction`](Leis/Constitution/EC141WorkTime.lean#L146); [`ec141_reduction_cannot_lower_salary`](Leis/Constitution/EC141WorkTime.lean#L160); [`ec141_unchanged_total_does_not_authorize_lower_floor`](Leis/Constitution/EC141WorkTime.lean#L174); [`ec141_averaging_exception_needs_maximum_work_week_rest`](Leis/Constitution/EC141WorkTime.lean#L201); [`salary_cut_needs_collective_exception`](Leis/Constitution/IndividualLabourRights.lean#L20); [`general_collective_exception_does_not_waive_ec141_salary_guarantee`](Leis/Constitution/IndividualLabourRights.lean#L26); [`overtime_minimum_strictly_above_positive_normal_pay`](Leis/Constitution/IndividualLabourRights.lean#L74); [`vacation_cannot_omit_constitutional_third`](Leis/Constitution/IndividualLabourRights.lean#L86); [`accident_insurance_does_not_replace_fault_indemnity`](Leis/Constitution/IndividualLabourRights.lean#L123); [`minor_night_work_not_saved_by_apprenticeship`](Leis/Constitution/IndividualLabourRights.lean#L148); [`domestic_clause_lists_are_disjoint`](Leis/Constitution/IndividualLabourRights.lean#L168) |
| 8 | I–III e V–VIII: arranjo institucional, categoria, filiação, negociação, aposentados e proteção sindical; contribuição e condições rurais pendentes | [`prior_state_authorization_demand_violates_union_rule`](Leis/Constitution/SocialCollectiveRights.lean#L90); [`union_category_defense_does_not_require_affiliation`](Leis/Constitution/SocialCollectiveRights.lean#L108); [`forced_remaining_in_union_forbidden`](Leis/Constitution/SocialCollectiveRights.lean#L118); [`retirement_cannot_remove_affiliated_members_vote`](Leis/Constitution/SocialCollectiveRights.lean#L136); [`union_candidate_protected_before_election_result`](Leis/Constitution/SocialCollectiveRights.lean#L173); [`elected_union_alternate_protected_until_anniversary`](Leis/Constitution/SocialCollectiveRights.lean#L178); [`union_specific_dismissal_bar_ends_after_anniversary`](Leis/Constitution/SocialCollectiveRights.lean#L183) |
| 9 | decisão dos trabalhadores, necessidades inadiáveis em atividades essenciais e pressupostos de responsabilidade por abuso | [`essential_strike_needs_urgent_community_services`](Leis/Constitution/SocialCollectiveRights.lean#L210); [`strike_abuse_penalty_needs_legal_basis`](Leis/Constitution/SocialCollectiveRights.lean#L224) |
| 10 | participação de trabalhadores e empregadores em colegiados públicos de interesse profissional ou previdenciário | [`relevant_public_body_cannot_omit_employer_participation`](Leis/Constitution/SocialCollectiveRights.lean#L238) |
| 11 | garantia de eleição de representante em empresas com mais de 200 empregados e finalidade exclusiva | [`above_two_hundred_requires_election_guarantee`](Leis/Constitution/SocialCollectiveRights.lean#L249); [`company_representative_does_not_waive_union_participation`](Leis/Constitution/SocialCollectiveRights.lean#L253) |
| 12 | nacionalidade nata, requisitos de naturalização, igualdade sob reciprocidade, reserva de cargos e perda após EC 131/2023; § 5º pendente | [`foreign_birth_requires_brazilian_parent`](Leis/Constitution/Nationality.lean#L38); [`unregistered_foreign_birth_option_requires_majority`](Leis/Constitution/Nationality.lean#L45); [`exactly_fifteen_years_insufficient`](Leis/Constitution/Nationality.lean#L96); [`reserved_office_excludes_naturalized`](Leis/Constitution/Nationality.lean#L126); [`renunciation_cannot_cause_statelessness`](Leis/Constitution/Nationality.lean#L172); [`foreign_nationality_alone_does_not_authorize_loss`](Leis/Constitution/Nationality.lean#L176); [`native_nationality_loss_requires_renunciation`](Leis/Constitution/Nationality.lean#L181); [`portuguese_parity_requires_reciprocity`](Leis/Constitution/Nationality.lean#L196) |
| 13 | idioma oficial e enumeração de símbolos; autorização específica de símbolos próprios, com limites legais pendentes | [`portuguese_official_status_compatible_with_other_lawful_language_use`](Leis/Constitution/FederativeOrganization.lean#L23); [`national_symbol_catalogue_complete`](Leis/Constitution/FederativeOrganization.lean#L35) |
| 14 | §§ 1º–7º e 10: voto, elegibilidade, idades, reeleição, renúncia, parentesco e impugnação; regras militares e outros recortes pendentes | [`mandatory_voting_requires_age_range`](Leis/Constitution/PoliticalRights.lean#L52); [`illiterate_person_never_has_mandatory_vote`](Leis/Constitution/PoliticalRights.lean#L65); [`conscript_vote_unavailable`](Leis/Constitution/PoliticalRights.lean#L70); [`presidential_candidate_requires_native_nationality`](Leis/Constitution/PoliticalRights.lean#L124); [`unregistered_candidate_blocked`](Leis/Constitution/PoliticalRights.lean#L130); [`illiterate_candidate_blocked`](Leis/Constitution/PoliticalRights.lean#L135); [`third_consecutive_executive_period_blocked`](Leis/Constitution/PoliticalRights.lean#L149); [`existing_mandate_reelection_exception`](Leis/Constitution/PoliticalRights.lean#L201); [`mandate_challenge_requires_evidence`](Leis/Constitution/PoliticalRights.lean#L221) |
| 15 | vedação de cassação e fundamentos necessários de perda ou suspensão, com classificações legais certificadas; V: efetivação de suspensão por improbidade na via atual da LIA exige julgamento final qualificado | [`political_rights_cassation_always_forbidden`](Leis/Constitution/PoliticalRights.lean#L255); [`disability_alone_not_a_political_rights_loss_ground`](Leis/Constitution/PoliticalRights.lean#L259); [`criminal_effects_without_final_judgment_insufficient`](Leis/Constitution/PoliticalRights.lean#L264); [`effective_improbity_political_or_function_sanction_requires_final_judgment`](Leis/Constitution/AdministrativeImprobity.lean#L74) |
| 16 | distinção entre vigência e aplicabilidade eleitoral, com janela anual certificada externamente | [`in_force_does_not_entail_electoral_applicability`](Leis/Constitution/PoliticalRights.lean#L292); [`law_within_one_year_window_not_applicable`](Leis/Constitution/PoliticalRights.lean#L297) |
| 17 | recortes do caput e §§ 1º–9º: funcionamento, registro, coligações, desempenho por ciclo, migração e cotas de recursos e propaganda | [`one_third_spread_uses_ceiling`](Leis/Constitution/PartyPerformance.lean#L90); [`positive_seat_allocations_bound_unit_count`](Leis/Constitution/PartyPerformance.lean#L93); [`party_vote_route_sufficient`](Leis/Constitution/PartyPerformance.lean#L102); [`party_seat_route_sufficient`](Leis/Constitution/PartyPerformance.lean#L107); [`party_both_failed_routes_block_threshold`](Leis/Constitution/PartyPerformance.lean#L112); [`final_party_rule_implies_2026_rule`](Leis/Constitution/PartyPerformance.lean#L122); [`foreign_entity_financing_blocks_party_operation`](Leis/Constitution/PoliticalParties.lean#L37); [`paramilitary_organization_blocks_party_operation`](Leis/Constitution/PoliticalParties.lean#L42); [`post2020_proportional_coalition_forbidden`](Leis/Constitution/PoliticalParties.lean#L79); [`performance_exception_prevents_party_departure_loss`](Leis/Constitution/PoliticalParties.lean#L120); [`party_consent_prevents_departure_loss`](Leis/Constitution/PoliticalParties.lean#L125); [`migration_does_not_change_election_funding_reference`](Leis/Constitution/PoliticalParties.lean#L143); [`percentage_floor_iff_ceiling`](Leis/Constitution/PartyResourceQuotas.lean#L18); [`campaign_quota_intersection_accounted_once`](Leis/Constitution/PartyResourceQuotas.lean#L96); [`one_fund_cannot_compensate_other_women_quota`](Leis/Constitution/PartyResourceQuotas.lean#L144); [`thirty_percent_overlap_can_meet_both_funding_floors`](Leis/Constitution/PartyResourceQuotas.lean#L157) |
| 18 | autonomia, Capital Federal, Territórios, aprovação de reorganização estadual e condições prospectivas de reorganização municipal; legislação própria e convalidações pendentes | [`art18_autonomous_entity_catalogue_complete`](Leis/Constitution/FederativeOrganization.lean#L48); [`art18_requires_municipal_autonomy`](Leis/Constitution/FederativeOrganization.lean#L66); [`federal_territory_not_an_autonomous_federative_entity`](Leis/Constitution/FederativeOrganization.lean#L102); [`congressional_state_reorganization_approval_cannot_replace_plebiscite`](Leis/Constitution/FederativeOrganization.lean#L121); [`subset_population_approval_insufficient_for_state_reorganization`](Leis/Constitution/FederativeOrganization.lean#L125); [`municipal_studies_publication_must_precede_plebiscite`](Leis/Constitution/FederativeOrganization.lean#L161); [`municipal_plebiscite_must_precede_state_law`](Leis/Constitution/FederativeOrganization.lean#L166); [`municipal_reorganization_outside_federal_law_period_blocked`](Leis/Constitution/FederativeOrganization.lean#L171) |
| 19 | vedações aos entes: culto estatal, subvenção religiosa, interferência e aliança proibidas; colaboração qualificada, fé pública e distinções/preferências com classificações certificadas | [`public_interest_collaboration_does_not_allow_state_cult_establishment`](Leis/Constitution/FederativeOrganization.lean#L205); [`art19_public_document_faith_rule_applies_to_every_entity`](Leis/Constitution/FederativeOrganization.lean#L228) |
| 20 | fundamentos alternativos de domínio: terras devolutas, águas e parcelas de ilhas, demais categorias certificadas, participação/compensação e limite da faixa de fronteira; cadastro e regras legais pendentes | [`established_union_asset_basis_survives_additional_alternative_bases`](Leis/Constitution/UnionAssets.lean#L116); [`multi_state_water_basis_requires_two_distinct_recorded_states`](Leis/Constitution/UnionAssets.lean#L123); [`coastal_municipal_seat_parcel_needs_preserved_federal_area_basis`](Leis/Constitution/UnionAssets.lean#L135); [`state_domain_exclusion_blocks_this_coastal_island_basis`](Leis/Constitution/UnionAssets.lean#L142); [`municipal_seat_island_exception_does_not_remove_certified_marine_land_basis`](Leis/Constitution/UnionAssets.lean#L149); [`qualified_resource_compensation_satisfies_alternative_without_participation`](Leis/Constitution/UnionAssets.lean#L173); [`constitutional_border_width_does_not_supply_vacant_land_classification`](Leis/Constitution/UnionAssets.lean#L192) |
| 21 | XI–XIII, XVI, XXIII a–d e XXVI: modalidades e outorga de serviços, instituições DF/Territórios, classificação indicativa, nuclear e administração de dados; demais incisos e normas legais pendentes | [`indirect_federal_service_operation_requires_effective_outorga`](Leis/Constitution/UnionMaterialCompetence.lean#L58); [`private_contract_alone_not_a_federal_service_outorga`](Leis/Constitution/UnionMaterialCompetence.lean#L67); [`energy_operation_requires_applicable_state_articulation`](Leis/Constitution/UnionMaterialCompetence.lean#L74); [`territory_defender_inclusion_does_not_include_DF_defender_in_XIII`](Leis/Constitution/UnionMaterialCompetence.lean#L94); [`indicative_classification_compatible_with_expression_without_censorship`](Leis/Constitution/UnionMaterialCompetence.lean#L105); [`nuclear_permission_cannot_replace_peaceful_purpose`](Leis/Constitution/UnionMaterialCompetence.lean#L155); [`medical_production_included_without_general_industrial_production_permission`](Leis/Constitution/UnionMaterialCompetence.lean#L160); [`nuclear_fault_requirement_independent_of_whether_fault_was_established`](Leis/Constitution/UnionMaterialCompetence.lean#L177) |
| 22 | vocabulário e índice dos incisos; autorização específica por LC federal, quóruns e escopo; classificação material e formação completa certificadas | [`art22_matter_maps_to_constitutional_clause`](Leis/Constitution/LegislativeCompetence.lean#L79); [`ordinary_law_cannot_supply_art22_delegation_authority`](Leis/Constitution/LegislativeCompetence.lean#L147); [`failed_senate_complementary_vote_blocks_art22_authorization`](Leis/Constitution/LegislativeCompetence.lean#L155); [`art22_authorization_requires_specific_question`](Leis/Constitution/LegislativeCompetence.lean#L162); [`unlisted_question_cannot_use_art22_authorization`](Leis/Constitution/LegislativeCompetence.lean#L168); [`municipality_cannot_use_art22_state_authorization_route`](Leis/Constitution/LegislativeCompetence.lean#L175); [`art22_authorization_votes_have_attendance`](Leis/Constitution/LegislativeCompetence.lean#L185) |
| 23 | vocabulário da competência material comum e requisitos abstratos do marco de cooperação; repartição operacional e legislação complementar pendentes | [`common_municipal_task_does_not_supply_art22_state_authorization_capacity`](Leis/Constitution/ConcurrentCompetence.lean#L50); [`absence_of_cooperation_framework_does_not_remove_common_competence`](Leis/Constitution/ConcurrentCompetence.lean#L54) |
| 24 | vias federal geral, regional suplementar e plena; efeito temporal por disposição de lei regional originalmente válida, preservando texto e existência formal; conflitos e enquadramento certificados | [`full_regional_route_requires_absence_of_federal_general_law`](Leis/Constitution/ConcurrentCompetence.lean#L106); [`federal_concurrent_route_cannot_be_only_particular_norms`](Leis/Constitution/ConcurrentCompetence.lean#L112); [`concurrent_suspension_evaluation_preserves_law_text`](Leis/Constitution/ConcurrentCompetence.lean#L173); [`concurrent_suspension_does_not_revoke_formal_existence`](Leis/Constitution/ConcurrentCompetence.lean#L177); [`suspended_concurrent_provision_must_be_certified_contrary`](Leis/Constitution/ConcurrentCompetence.lean#L181); [`qualified_state_provision_effective_before_federal_supervenience`](Leis/Constitution/ConcurrentCompetence.lean#L195); [`compatible_state_provision_remains_effective_at_federal_start`](Leis/Constitution/ConcurrentCompetence.lean#L204); [`conflicting_state_provision_suspended_at_federal_start`](Leis/Constitution/ConcurrentCompetence.lean#L212) |
| 32 | § 1º: capacidade legislativa estadual do DF para a via de autorização do art. 22; demais competências e dispositivos pendentes | [`federal_district_has_state_legislative_capacity_for_art22`](Leis/Constitution/LegislativeCompetence.lean#L182) |
| 34 | fundamentos materiais de intervenção da União em Estados/DF, duração da dívida e gatilhos de provocação; fatos, necessidade e condições detalhadas certificados | [`exactly_two_years_insufficient_for_art34_debt_ground`](Leis/Constitution/FederalInterventionGrounds.lean#L122); [`force_majeure_blocks_state_funded_debt_ground`](Leis/Constitution/FederalInterventionGrounds.lean#L128); [`art34_debt_duration_implies_art35_duration`](Leis/Constitution/FederalInterventionGrounds.lean#L137); [`nonconsecutive_default_cannot_supply_state_debt_ground`](Leis/Constitution/FederalInterventionGrounds.lean#L143); [`judiciary_power_restoration_requires_STF_requisition`](Leis/Constitution/FederalInterventionProcedure.lean#L157); [`filing_PGR_representation_alone_does_not_meet_art36III`](Leis/Constitution/FederalInterventionProcedure.lean#L162) |
| 35 | recorte federal de Municípios em Território: fundamentos e duração da dívida; não formaliza intervenção estadual nem inventa legislação territorial | [`federal_intervention_route_does_not_target_municipality_inside_state`](Leis/Constitution/FederalInterventionGrounds.lean#L117); [`exactly_two_years_sufficient_for_art35_debt_duration`](Leis/Constitution/FederalInterventionGrounds.lean#L125); [`force_majeure_blocks_territory_municipal_debt_ground`](Leis/Constitution/FederalInterventionGrounds.lean#L132) |
| 36 | recorte federal de gatilhos, decreto, submissão/convocação em 24 horas, alternativa limitada do § 3º e retorno de autoridades; formação, controles e execução integral pendentes | [`judiciary_power_restoration_requires_STF_requisition`](Leis/Constitution/FederalInterventionProcedure.lean#L157); [`filing_PGR_representation_alone_does_not_meet_art36III`](Leis/Constitution/FederalInterventionProcedure.lean#L162); [`ordinary_intervention_requires_timely_congress_submission`](Leis/Constitution/FederalInterventionProcedure.lean#L168); [`congress_not_functioning_requires_timely_extraordinary_convocation`](Leis/Constitution/FederalInterventionProcedure.lean#L178); [`mere_judicial_requisition_not_always_a_limited_suspension_case`](Leis/Constitution/FederalInterventionProcedure.lean#L189); [`submission_after_twenty_four_hours_not_timely`](Leis/Constitution/FederalInterventionProcedure.lean#L193); [`ceased_reasons_require_return_absent_legal_impediment`](Leis/Constitution/FederalInterventionProcedure.lean#L208) |
| 37 | caput, I–V, IX e § 2º: princípios, acesso, concurso, prazo e prorrogação, prioridade, comissão/confiança, temporários e consequências com qualificações externas; XVI–XVII e § 10: acumulação de dois vínculos, teto por vínculo e proventos com remuneração pública; § 6º: responsabilidade objetiva da entidade, legitimidade passiva, dolo/culpa no regresso e limites do histórico de pagamentos; § 13: requisitos da readaptação e manutenção da remuneração de origem; XIX–XX: lei específica, fases de constituição de entidades, áreas fundacionais e autorização de expansão da matriz; XXI: rota licitatória/exceção legal, indispensabilidade, igualdade de qualificações e proposta de referência do contrato; XVIII, XXII e §§ 1º, 3º, 8º, 16: publicidade, usuário, acesso protegido, contratos de desempenho, avaliação e integração fazendária; X, XIII–XV: reserva de lei, revisão geral com data/índice uniformes, omissão, vinculação, não cascata e irredutibilidade; XI e §§ 9º, 11–12: soma da base, exclusões indenizatórias com transição EC 135, referências e subtetos qualificados; VI–VII: associação civil, greve, segurança pública, mediação e tratamento financeiro da paralisação; VIII: reserva legal, alocação de vagas distintas e adaptações físicas qualificadas; §§ 4º–5º: tipificação dolosa atual, efetivação de sanções, indisponibilidade agregada, créditos de ressarcimento e prescrição/transição; XII e §§ 7º, 14–15: comparação de vencimentos, informação privilegiada, vínculos contributivos e complementação com transições EC 103 | [`public_administration_principle_catalogue_complete`](Leis/Constitution/PublicRecruitment.lean#L23); [`efficient_administration_still_requires_legality`](Leis/Constitution/PublicRecruitment.lean#L40); [`titles_only_do_not_satisfy_ordinary_public_competition_route`](Leis/Constitution/PublicRecruitment.lean#L77); [`competition_extension_cannot_occur_twice`](Leis/Constitution/PublicRecruitment.lean#L115); [`two_years_plus_positive_remainder_exceeds_competition_initial_limit`](Leis/Constitution/PublicRecruitment.lean#L119); [`valid_competition_extension_requires_same_original_period`](Leis/Constitution/PublicRecruitment.lean#L122); [`confidence_function_cannot_be_filled_without_effective_position`](Leis/Constitution/PublicRecruitment.lean#L161); [`free_appointment_label_does_not_allow_routine_operational_commission_job`](Leis/Constitution/PublicRecruitment.lean#L166); [`short_contract_term_does_not_substitute_temporary_need`](Leis/Constitution/PublicRecruitment.lean#L183); [`teacher_and_other_category_passes_post_ec138`](Leis/Constitution/PublicAccumulation.lean#L73); [`accumulation_pair_category_symmetric`](Leis/Constitution/PublicAccumulation.lean#L77); [`nonteacher_pair_requires_both_regulated_health_roles`](Leis/Constitution/PublicAccumulation.lean#L81); [`three_bonds_do_not_pass_two_bond_accumulation_route`](Leis/Constitution/PublicAccumulation.lean#L88); [`accumulation_requires_distinct_bond_identities`](Leis/Constitution/PublicAccumulation.lean#L93); [`permitted_category_does_not_replace_schedule_compatibility`](Leis/Constitution/PublicAccumulation.lean#L97); [`valid_accumulation_respects_each_bond_ceiling`](Leis/Constitution/PublicAccumulation.lean#L101); [`ordinary_rpps_retirement_plus_nonaccumulable_public_pay_blocked`](Leis/Constitution/PublicAccumulation.lean#L132); [`general_regime_retirement_not_automatically_under_paragraph10_bar`](Leis/Constitution/PublicAccumulation.lean#L135); [`entity_objective_liability_does_not_require_agent_fault_established`](Leis/Constitution/PublicCivilLiability.lean#L44); [`public_service_nonuser_not_excluded_from_objective_liability`](Leis/Constitution/PublicCivilLiability.lean#L49); [`public_entity_status_does_not_replace_causal_connection`](Leis/Constitution/PublicCivilLiability.lean#L54); [`private_person_without_public_service_qualification_not_in_paragraph6_route`](Leis/Constitution/PublicCivilLiability.lean#L58); [`initial_public_damage_action_not_directed_to_individual_agent`](Leis/Constitution/PublicCivilLiability.lean#L77); [`objective_entity_liability_does_not_establish_agent_recourse`](Leis/Constitution/PublicCivilLiability.lean#L88); [`public_liability_recovery_history_preserves_financial_bounds`](Leis/Constitution/PublicCivilLiability.lean#L136); [`public_damage_ledger_cannot_overpay_fixed_victim_award`](Leis/Constitution/PublicCivilLiability.lean#L156); [`agent_recovery_cannot_exceed_entity_damage_payments`](Leis/Constitution/PublicCivilLiability.lean#L162); [`positive_agent_recovery_requires_established_fault`](Leis/Constitution/PublicCivilLiability.lean#L167); [`no_established_agent_fault_keeps_recovery_zero`](Leis/Constitution/PublicCivilLiability.lean#L178); [`compatible_readaptation_does_not_waive_destination_schooling`](Leis/Constitution/PublicServiceStability.lean#L179); [`readaptation_preserves_original_position_remuneration`](Leis/Constitution/PublicServiceStability.lean#L184); [`federal_administrative_statute_text_approved_by_both_houses`](Leis/Constitution/AdministrativeEntities.lean#L47); [`ordinary_law_alone_does_not_meet_foundation_area_complementary_requirement`](Leis/Constitution/AdministrativeEntities.lean#L96); [`private_foundation_institution_requires_area_framework`](Leis/Constitution/AdministrativeEntities.lean#L101); [`administrative_entity_history_retains_specific_legislative_basis`](Leis/Constitution/AdministrativeEntities.lean#L134); [`private_entity_authorization_not_direct_constitution`](Leis/Constitution/AdministrativeEntities.lean#L146); [`constituted_entity_legislative_basis_has_bicameral_text`](Leis/Constitution/AdministrativeEntities.lean#L154); [`constituted_entity_has_no_creation_successor`](Leis/Constitution/AdministrativeEntities.lean#L163); [`subsidiary_authority_requires_matching_parent_effect`](Leis/Constitution/AdministrativeEntities.lean#L189); [`creation_of_parent_not_itself_subsidiary_authorization`](Leis/Constitution/AdministrativeEntities.lean#L194); [`tender_cannot_include_dispensable_technical_or_economic_requirement`](Leis/Constitution/PublicProcurement.lean#L69); [`equal_qualification_rule_transfers_to_comparable_competitor`](Leis/Constitution/PublicProcurement.lean#L78); [`unlisted_qualification_cannot_be_imposed_on_tender_competitor`](Leis/Constitution/PublicProcurement.lean#L90); [`direct_contracting_requires_concretely_qualified_legal_exception`](Leis/Constitution/PublicProcurement.lean#L136); [`tender_cannot_award_to_unlisted_competitor`](Leis/Constitution/PublicProcurement.lean#L142); [`procurement_contract_must_reference_selected_proposal`](Leis/Constitution/PublicProcurement.lean#L167); [`explicit_payment_clause_does_not_replace_effective_proposal_conditions`](Leis/Constitution/PublicProcurement.lean#L171); [`educational_purpose_does_not_excuse_personal_promotion`](Leis/Constitution/AdministrativeGovernance.lean#L46); [`internal_service_review_does_not_replace_external_assessment`](Leis/Constitution/AdministrativeGovernance.lean#L75); [`qualified_user_access_requires_timely_response`](Leis/Constitution/AdministrativeGovernance.lean#L94); [`user_participation_does_not_remove_constitutional_disclosure_guards`](Leis/Constitution/AdministrativeGovernance.lean#L101); [`autonomy_contract_without_fixed_performance_targets_fails`](Leis/Constitution/AdministrativeGovernance.lean#L131); [`performance_targets_do_not_replace_management_controls`](Leis/Constitution/AdministrativeGovernance.lean#L135); [`repeating_same_evaluator_does_not_create_joint_evaluation`](Leis/Constitution/AdministrativeGovernance.lean#L170); [`completed_policy_assessment_does_not_replace_result_disclosure`](Leis/Constitution/AdministrativeGovernance.lean#L175); [`integrated_tax_action_does_not_waive_sharing_legal_basis`](Leis/Constitution/AdministrativeGovernance.lean#L205); [`budget_appropriation_alone_does_not_supply_specific_pay_law`](Leis/Constitution/PublicRemunerationRules.lean#L35); [`specific_pay_law_requires_applicable_reserved_initiative`](Leis/Constitution/PublicRemunerationRules.lean#L40); [`judicial_isonomy_increase_cannot_supply_specific_pay_law`](Leis/Constitution/PublicRemunerationRules.lean#L44); [`general_annual_review_cannot_distinguish_dates_or_indices`](Leis/Constitution/PublicRemunerationRules.lean#L87); [`missing_annual_review_proposal_does_not_itself_authorize_indemnity`](Leis/Constitution/PublicRemunerationRules.lean#L118); [`judicial_review_index_not_substitute_for_pay_legislation`](Leis/Constitution/PublicRemunerationRules.lean#L121); [`ordinary_pay_equality_argument_does_not_authorize_automatic_link`](Leis/Constitution/PublicRemunerationRules.lean#L130); [`positive_prior_public_increments_cannot_cascade_into_new_base`](Leis/Constitution/PublicRemunerationRules.lean#L147); [`public_pay_nominal_cut_needs_a_qualified_constitutional_exception`](Leis/Constitution/PublicRemunerationRules.lean#L177); [`nonindemnity_component_is_counted_in_full`](Leis/Constitution/PublicPayCeiling.lean#L51); [`each_counted_component_bounded_by_pay_ceiling_base`](Leis/Constitution/PublicPayCeiling.lean#L56); [`adding_pay_components_cannot_reduce_ceiling_base`](Leis/Constitution/PublicPayCeiling.lean#L70); [`selected_public_subceiling_cannot_exceed_national_ceiling`](Leis/Constitution/PublicPayCeiling.lean#L111); [`paragraph12_unified_limit_does_not_cover_deputies_or_councilors`](Leis/Constitution/PublicPayCeiling.lean#L114); [`ceiling_ledger_respects_selected_and_national_limit`](Leis/Constitution/PublicPayCeiling.lean#L137); [`personal_advantage_label_does_not_remove_unqualified_payment_from_cap`](Leis/Constitution/PublicPayCeiling.lean#L142); [`capital_support_alone_does_not_establish_paragraph9_payroll_or_operating_condition`](Leis/Constitution/PublicPayCeiling.lean#L159); [`unqualified_private_strike_law_application_does_not_establish_public_service_regime`](Leis/Constitution/PublicServiceCollectiveRights.lean#L54); [`civil_security_union_association_does_not_establish_strike_permission`](Leis/Constitution/PublicServiceCollectiveRights.lean#L59); [`public_security_strike_bar_does_not_remove_qualified_mediation_duty`](Leis/Constitution/PublicServiceCollectiveRights.lean#L74); [`state_illegality_caused_strike_blocks_wage_deduction`](Leis/Constitution/PublicServiceCollectiveRights.lean#L111); [`strike_deduction_cannot_exceed_qualified_unworked_pay`](Leis/Constitution/PublicServiceCollectiveRights.lean#L116); [`ordinary_strike_without_qualified_compensation_retains_deduction`](Leis/Constitution/PublicServiceCollectiveRights.lean#L122); [`reserved_disability_slot_must_belong_to_calculation_unit`](Leis/Constitution/DisabilityPublicAccess.lean#L45); [`disability_reserved_count_cannot_exceed_qualified_total`](Leis/Constitution/DisabilityPublicAccess.lean#L51); [`positive_legal_reservation_minimum_cannot_be_met_by_empty_reserved_list`](Leis/Constitution/DisabilityPublicAccess.lean#L56); [`own_assistive_technology_does_not_waive_due_reasonable_accommodation`](Leis/Constitution/DisabilityPublicAccess.lean#L85); [`identical_physical_criteria_need_specific_functional_indispensability`](Leis/Constitution/DisabilityPublicAccess.lean#L90); [`mere_voluntary_illegal_conduct_does_not_establish_current_improbity`](Leis/Constitution/AdministrativeImprobity.lean#L42); [`article10_improbity_requires_proved_actual_treasury_damage`](Leis/Constitution/AdministrativeImprobity.lean#L47); [`effective_improbity_political_or_function_sanction_requires_final_judgment`](Leis/Constitution/AdministrativeImprobity.lean#L74); [`article11_finding_does_not_itself_supply_current_political_suspension_or_function_loss`](Leis/Constitution/AdministrativeImprobity.lean#L78); [`improbity_consequences_do_not_alone_bar_independently_applicable_criminal_action`](Leis/Constitution/AdministrativeImprobity.lean#L90); [`aggregated_improbity_asset_measures_respect_same_case_maximum`](Leis/Constitution/AdministrativeImprobity.lean#L127); [`prospective_civil_fine_does_not_increase_modeled_asset_freeze_maximum`](Leis/Constitution/AdministrativeImprobity.lean#L131); [`no_additional_same_facts_restitution_after_full_reimbursement`](Leis/Constitution/AdministrativeImprobity.lean#L156); [`accounts_court_title_not_automatically_imprescriptible_under_tema897`](Leis/Constitution/AdministrativeImprobity.lean#L195); [`tema897_restitution_classification_does_not_require_prior_final_improbity_conviction`](Leis/Constitution/AdministrativeImprobity.lean#L200); [`culpa_repeal_alone_does_not_automatically_undo_protected_final_improbity_judgment`](Leis/Constitution/AdministrativeImprobity.lean#L230); [`new_improbity_prescription_marker_cannot_predate_reform_publication`](Leis/Constitution/AdministrativeImprobity.lean#L241); [`comparable_branch_wage_above_executive_reference_fails_art37XII`](Leis/Constitution/PublicServiceTransitions.lean#L17); [`privileged_access_requirements_do_not_replace_legal_restrictions`](Leis/Constitution/PublicServiceTransitions.lean#L39); [`old_rgps_retirement_does_not_require_bond_termination_under_paragraph14`](Leis/Constitution/PublicServiceTransitions.lean#L91); [`paragraph14_termination_response_cannot_target_unrelated_bond`](Leis/Constitution/PublicServiceTransitions.lean#L98); [`paragraph14_response_must_include_every_required_origin_bond`](Leis/Constitution/PublicServiceTransitions.lean#L105); [`new_public_pension_supplement_requires_qualified_constitutional_basis`](Leis/Constitution/PublicServiceTransitions.lean#L140) |
| 38 | I–V: afastamento por mandato, opção remuneratória de prefeito/vereador, contagem de tempo e permanência no RPPS de origem | [`mayor_mandate_requires_leave_despite_schedule_compatibility`](Leis/Constitution/PublicAccumulation.lean#L167); [`incompatible_councilor_has_mayor_leave_and_pay_choice`](Leis/Constitution/PublicAccumulation.lean#L170); [`compatible_councilor_keeps_public_job_and_both_remunerations`](Leis/Constitution/PublicAccumulation.lean#L173); [`elected_mandate_leave_does_not_count_for_merit_promotion`](Leis/Constitution/PublicAccumulation.lean#L187); [`election_does_not_authorize_switching_origin_rpps`](Leis/Constitution/PublicAccumulation.lean#L197) |
| 39 | §§ 1º–4º, 6º e 9º: critérios, escolas/promoção, direitos remissivos, núcleo mensal do subsídio, publicação anual e incorporação com transição EC 103 | [`school_course_alone_does_not_establish_all_promotion_requirements`](Leis/Constitution/PublicServicePersonnel.lean#L39); [`public_service_vacation_pay_retains_constitutional_third`](Leis/Constitution/PublicServicePersonnel.lean#L68); [`positive_monthly_gratification_does_not_fit_single_parcel_subsidy`](Leis/Constitution/PublicServicePersonnel.lean#L94); [`annual_pay_publication_must_cover_every_qualified_post`](Leis/Constitution/PublicServicePersonnel.lean#L130); [`temporary_advantage_incorporation_after_ec103_cutoff_blocked`](Leis/Constitution/PublicServicePersonnel.lean#L160) |
| 41 | caput e §§ 1º–4º: aquisição de estabilidade, rotas de perda, reintegração, ocupante estável e disponibilidade; art. 169 permanece qualificado externamente | [`stability_acquisition_requires_three_effective_civil_years`](Leis/Constitution/PublicServiceStability.lean#L29); [`three_years_alone_do_not_substitute_special_assessment`](Leis/Constitution/PublicServiceStability.lean#L33); [`generic_assessment_without_purpose_specific_commission_insufficient`](Leis/Constitution/PublicServiceStability.lean#L38); [`stable_position_judicial_loss_requires_final_judgment`](Leis/Constitution/PublicServiceStability.lean#L77); [`administrative_stable_position_loss_requires_full_defense`](Leis/Constitution/PublicServiceStability.lean#L82); [`performance_stable_position_loss_requires_complementary_law_and_defense`](Leis/Constitution/PublicServiceStability.lean#L89); [`qualified_judicial_dismissal_invalidation_requires_reinstatement`](Leis/Constitution/PublicServiceStability.lean#L128); [`stable_current_occupant_does_not_block_reinstatement`](Leis/Constitution/PublicServiceStability.lean#L135); [`abolished_stable_position_awaiting_reuse_requires_paid_availability`](Leis/Constitution/PublicServiceStability.lean#L155) |
| 44 | Casas distintas, duração civil exata da legislatura e composição certificada conectada aos denominadores de histórico bicameral | [`composition_checked_promulgated_bill_retains_bicameral_text_approval`](Leis/Constitution/FederalCongressComposition.lean#L136) |
| 45 | eleição proporcional, limites de deputados por Estado/DF, quatro por Território e base legal/populacional com condições temporais certificadas; repartição populacional pendente | [`territory_representation_requires_four_deputies_and_no_senators`](Leis/Constitution/FederalCongressComposition.lean#L44) |
| 46 | três senadores por Estado/DF, eleição majoritária, mandato de oito anos, renovação alternada quadrienal e dois suplentes; soma senatorial derivada do cadastro | [`represented_unit_senate_sum_equals_three_per_state_or_df`](Leis/Constitution/FederalCongressComposition.lean#L102); [`qualified_congress_senate_size_is_three_times_represented_units`](Leis/Constitution/FederalCongressComposition.lean#L117); [`twenty_seven_represented_units_give_eighty_one_senators`](Leis/Constitution/FederalCongressComposition.lean#L122); [`successive_senate_renewal_quantities_sum_to_three_per_unit`](Leis/Constitution/FederalCongressComposition.lean#L185); [`senate_renewal_returns_to_phase_after_two_elections`](Leis/Constitution/FederalCongressComposition.lean#L188); [`senatorial_ticket_requires_two_alternates`](Leis/Constitution/FederalCongressComposition.lean#L204) |
| 47 | caput: quórum de presença e maioria de votos em votação binária | [`no_ordinary_without_attendance`](Leis/Constitution/Voting.lean#L53); [`tied_vote_not_ordinary`](Leis/Constitution/Voting.lean#L58) |
| 50 | convocação e comparecimento pessoal ou justificação, via voluntária ministerial, pedido escrito pela Mesa e fundamentos distintos de recusa, falsidade e falta de atendimento em trinta dias; processo de responsabilização pendente | [`justified_absence_excludes_art50_absence_ground`](Leis/Constitution/ParliamentaryOversight.lean#L85); [`art50_unjustified_absence_fails_attendance_recut`](Leis/Constitution/ParliamentaryOversight.lean#L90); [`voluntary_minister_initiative_does_not_replace_board_agreement`](Leis/Constitution/ParliamentaryOversight.lean#L114); [`timely_truthful_information_excludes_art50_written_ground`](Leis/Constitution/ParliamentaryOversight.lean#L176); [`early_qualified_refusal_does_not_wait_for_thirty_days`](Leis/Constitution/ParliamentaryOversight.lean#L185); [`late_reply_does_not_supply_timely_information`](Leis/Constitution/ParliamentaryOversight.lean#L191); [`overdue_unanswered_request_has_qualified_constitutional_ground`](Leis/Constitution/ParliamentaryOversight.lean#L200) |
| 57 | caput e §§ 1º–2º: quatro datas nominais, cálculo do primeiro dia útil com prova de minimalidade e condição da aprovação da LDO para interrupção de julho; calendário civil concreto certificado | [`business_start_has_zero_transfer`](Leis/Constitution/LegislativeCalendar.lean#L39); [`nonbusiness_start_cannot_have_zero_transfer`](Leis/Constitution/LegislativeCalendar.lean#L43); [`computed_first_business_day_is_business_and_minimal`](Leis/Constitution/LegislativeCalendar.lean#L47); [`qualified_meeting_transfer_uses_first_business_day`](Leis/Constitution/LegislativeCalendar.lean#L88); [`qualified_meeting_transfer_never_anticipates_nominal_date`](Leis/Constitution/LegislativeCalendar.lean#L100); [`july_recess_requires_approval_of_budget_guidelines`](Leis/Constitution/LegislativeCalendar.lean#L124); [`annual_budget_approval_cannot_replace_budget_guidelines`](Leis/Constitution/LegislativeCalendar.lean#L128) |
| 58 | § 2º I: recurso de um décimo da Casa e dispensa regimental de plenário com deliberação ordinária da comissão; § 3º: um terço separado por Casa, fato determinado, prazo e limites de atos próprios de CPI e encaminhamento ao MP | [`one_third_signatures_use_ceiling`](Leis/Constitution/ParliamentaryCommittees.lean#L19); [`one_tenth_signatures_use_ceiling`](Leis/Constitution/ParliamentaryCommittees.lean#L23); [`repeated_identity_cannot_supply_cpi_signatures`](Leis/Constitution/ParliamentaryCommittees.lean#L46); [`effective_one_tenth_appeal_blocks_committee_conclusive_decision`](Leis/Constitution/ParliamentaryCommittees.lean#L77); [`joint_cpi_requires_one_third_in_each_house`](Leis/Constitution/ParliamentaryCommittees.lean#L120); [`joint_cpi_cannot_replace_missing_senate_support_with_chamber_support`](Leis/Constitution/ParliamentaryCommittees.lean#L126); [`composition_checked_joint_cpi_preserves_each_house_threshold`](Leis/Constitution/ParliamentaryCommittees.lean#L136); [`cpi_fixed_term_cannot_exceed_legislature`](Leis/Constitution/ParliamentaryCommittees.lean#L144); [`cpi_act_within_own_authority_requires_unexpired_term`](Leis/Constitution/ParliamentaryCommittees.lean#L183); [`cpi_cannot_order_telephone_interception_by_own_authority`](Leis/Constitution/ParliamentaryCommittees.lean#L187); [`cpi_cannot_impose_criminal_or_civil_sentence`](Leis/Constitution/ParliamentaryCommittees.lean#L194); [`appropriate_cpi_findings_require_prosecutor_referral`](Leis/Constitution/ParliamentaryCommittees.lean#L213) |
| 59 | incisos I–VII: sete espécies normativas | [`legislative_instruments_complete`](Leis/Constitution/Legislation.lean#L27); [`seven_legislative_instruments`](Leis/Constitution/Legislation.lean#L31) |
| 60 | iniciativa e condições modeladas dos §§ 1º–5º; promulgação como tipo | [`amendment_all_rounds_have_attendance`](Leis/Constitution/Amendment.lean#L139); [`intervention_blocks_amendment`](Leis/Constitution/Amendment.lean#L151); [`defense_blocks_amendment`](Leis/Constitution/Amendment.lean#L160); [`siege_blocks_amendment`](Leis/Constitution/Amendment.lean#L169); [`protected_separation_blocks`](Leis/Constitution/Amendment.lean#L178); [`no_same_session_resubmission`](Leis/Constitution/Amendment.lean#L184) |
| 61 | legitimados, iniciativa reservada presidencial (§ 1º) e requisitos numéricos da iniciativa popular (§ 2º) | [`popular_initiative_requires_five_states`](Leis/Constitution/Legislation.lean#L104); [`below_one_percent_blocks`](Leis/Constitution/Legislation.lean#L108); [`insufficient_states_blocks`](Leis/Constitution/Legislation.lean#L115); [`insufficient_local_signatures_blocks`](Leis/Constitution/Legislation.lean#L127); [`reserved_subject_requires_president`](Leis/Constitution/LawInitiative.lean#L38); [`citizen_petition_cannot_override_presidential_reservation`](Leis/Constitution/LawInitiative.lean#L43); [`citizen_introduction_requires_qualifying_petition`](Leis/Constitution/LawInitiative.lean#L95); [`introduced_promulgated_bill_preserves_bicameral_approval`](Leis/Constitution/LawInitiative.lean#L117) |
| 62 | caput e recortes dos §§ 1º–12: matéria, tributação, prazos, parecer, juízo de cada Casa, urgência, reedição e preservação | [`recess_pauses_mp_clock`](Leis/Constitution/ProvisionalMeasure.lean#L20); [`mp_without_urgency_blocked`](Leis/Constitution/ProvisionalMeasure.lean#L62); [`complementary_subject_blocks_mp`](Leis/Constitution/ProvisionalMeasure.lean#L67); [`pending_mp_expires_after_extension`](Leis/Constitution/ProvisionalMeasure.lean#L99); [`altered_conversion_preserves_mp`](Leis/Constitution/ProvisionalMeasure.lean#L104); [`mp_cannot_have_third_pending_period`](Leis/Constitution/ProvisionalMeasure.lean#L108); [`rejected_mp_cannot_return_in_same_session`](Leis/Constitution/ProvisionalMeasure.lean#L122); [`ordinary_tax_increase_requires_conversion_in_issue_year`](Leis/Constitution/MPDeliberation.lean#L37); [`future_commission_report_cannot_authorize_merit`](Leis/Constitution/MPDeliberation.lean#L86); [`senate_requires_own_prior_admissibility`](Leis/Constitution/MPDeliberation.lean#L94); [`mp_joint_session_cannot_replace_separate_merit`](Leis/Constitution/MPDeliberation.lean#L82); [`mp_does_not_block_other_house`](Leis/Constitution/MPDeliberation.lean#L139); [`mp_out_of_scope_item_not_blocked`](Leis/Constitution/MPDeliberation.lean#L145) |
| 63 | vedações de aumento de despesa com classificação e exceção certificadas | [`administrative_expenditure_increase_blocked`](Leis/Constitution/LegislativeConstraints.lean#L31); [`presidential_expenditure_exception_required`](Leis/Constitution/LegislativeConstraints.lean#L36) |
| 64 | Casa inicial, urgência de 45 dias por Casa, códigos e itens com prazo constitucional; janela de dez dias | [`presidential_law_starts_in_chamber`](Leis/Constitution/Legislation.lean#L63); [`code_bill_not_subject_to_urgency_clock`](Leis/Constitution/LegislativeConstraints.lean#L54); [`constitutional_deadline_item_exempt`](Leis/Constitution/LegislativeConstraints.lean#L59) |
| 65 | revisão, arquivamento e devolução; histórico bicameral com identidade de versão | [`reviewing_house_distinct`](Leis/Constitution/Legislation.lean#L52); [`amended_bill_returns`](Leis/Constitution/Legislation.lean#L151); [`rejected_bill_archived`](Leis/Constitution/Legislation.lean#L152); [`bill_reachable_preserves_procedure_invariant`](Leis/Constitution/BillProcedure.lean#L142); [`sent_bill_has_same_text_approved_by_both`](Leis/Constitution/BillProcedure.lean#L155); [`archived_bill_has_no_next_step`](Leis/Constitution/BillProcedure.lean#L168) |
| 66 | prazos, sanção tácita, veto parcial, quórum de rejeição e sucessão de promulgadores | [`nonbusiness_day_pauses_veto_clock`](Leis/Constitution/Sanction.lean#L27); [`tacit_sanction_excludes_timely_veto`](Leis/Constitution/Sanction.lean#L47); [`partial_unit_cannot_be_vetoed`](Leis/Constitution/Sanction.lean#L97); [`isolated_word_cannot_be_vetoed`](Leis/Constitution/Sanction.lean#L101); [`veto_cannot_be_rejected_without_senate_majority`](Leis/Constitution/Sanction.lean#L115); [`promulgation_falls_to_vice_after_both_windows`](Leis/Constitution/Sanction.lean#L149); [`promulgated_bill_has_same_text_approved_by_both`](Leis/Constitution/BillProcedure.lean#L149); [`bill_without_senate_approval_cannot_be_promulgated`](Leis/Constitution/BillProcedure.lean#L161) |
| 67 | maioria absoluta de qualquer Casa para reapresentação de lei na mesma sessão | [`bill_can_return_with_chamber_majority`](Leis/Constitution/Legislation.lean#L167); [`bill_can_return_with_senate_majority`](Leis/Constitution/Legislation.lean#L173); [`rejected_bill_blocked_without_majorities`](Leis/Constitution/Legislation.lean#L179) |
| 68 | matérias excluídas, resolução e revisão em votação única sem emendas | [`delegated_review_forbids_amendments`](Leis/Constitution/LegislativeConstraints.lean#L120); [`complementary_law_cannot_be_delegated`](Leis/Constitution/LegislativeConstraints.lean#L127) |
| 69 | maioria absoluta na lei complementar | [`absoluteMajority_iff_minimum`](Leis/Constitution/Quorum.lean#L46); [`complementary_has_attendance`](Leis/Constitution/Voting.lean#L41); [`complementary_implies_ordinary`](Leis/Constitution/Voting.lean#L45) |
| 84 | X: competência presidencial para emitir decreto de intervenção no recorte dos arts. 34–36; demais incisos e condições de execução pendentes | [`federal_intervention_decree_requires_presidential_authority`](Leis/Constitution/FederalInterventionProcedure.lean#L165) |
| 142 | § 3º IV: proibição de sindicalização e greve para militar das Forças Armadas em caso qualificado | [`armed_forces_military_unionization_and_strike_both_barred`](Leis/Constitution/PublicServiceCollectiveRights.lean#L86) |
| 145 | caput e incisos I–III: catálogo de impostos, taxas e contribuição de melhoria com condições definicionais por inciso e possibilidade de instituição por cada ente; §§ 1º–4º: caráter pessoal sempre que possível com graduação pela capacidade econômica, vedação de base de cálculo própria de impostos, princípios do sistema tributário e busca de atenuação de efeitos regressivos | [`caput_tax_kinds_complete`](Leis/Constitution/Taxation.lean#L39); [`each_entity_may_institute_each_caput_kind`](Leis/Constitution/Taxation.lean#L166); [`caput_fee_requires_qualifying_grounds`](Leis/Constitution/Taxation.lean#L151); [`non_divisible_service_does_not_ground_fee`](Leis/Constitution/Taxation.lean#L84); [`potential_use_suffices_for_service_fee`](Leis/Constitution/Taxation.lean#L104); [`improvement_contribution_requires_public_work`](Leis/Constitution/Taxation.lean#L125); [`impersonal_tax_requires_certified_impossibility`](Leis/Constitution/Taxation.lean#L190); [`taxpayer_identification_blocked_without_law_or_rights`](Leis/Constitution/Taxation.lean#L210); [`fee_with_tax_calculation_base_fails_paragraph2`](Leis/Constitution/Taxation.lean#L226); [`tax_system_requires_each_principle`](Leis/Constitution/Taxation.lean#L257); [`regression_attenuation_commitment_does_not_assert_achievement`](Leis/Constitution/Taxation.lean#L288) |

## Cobertura de todos os artigos

`parcial` significa que apenas o recorte acima tem modelo; `texto` indica semântica pendente.

| Seção | Artigo | Texto de referência | Semântica |
| --- | --- | --- | --- |
| CF | 1 | [linha 13](sources/constituicao.md#L13) | parcial |
| CF | 2 | [linha 27](sources/constituicao.md#L27) | parcial |
| CF | 3 | [linha 29](sources/constituicao.md#L29) | parcial |
| CF | 4 | [linha 39](sources/constituicao.md#L39) | parcial |
| CF | 5 | [linha 67](sources/constituicao.md#L67) | parcial |
| CF | 6 | [linha 285](sources/constituicao.md#L285) | parcial |
| CF | 7 | [linha 289](sources/constituicao.md#L289) | parcial |
| CF | 8 | [linha 369](sources/constituicao.md#L369) | parcial |
| CF | 9 | [linha 389](sources/constituicao.md#L389) | parcial |
| CF | 10 | [linha 395](sources/constituicao.md#L395) | parcial |
| CF | 11 | [linha 397](sources/constituicao.md#L397) | parcial |
| CF | 12 | [linha 401](sources/constituicao.md#L401) | parcial |
| CF | 13 | [linha 449](sources/constituicao.md#L449) | parcial |
| CF | 14 | [linha 457](sources/constituicao.md#L457) | parcial |
| CF | 15 | [linha 525](sources/constituicao.md#L525) | parcial |
| CF | 16 | [linha 537](sources/constituicao.md#L537) | parcial |
| CF | 17 | [linha 541](sources/constituicao.md#L541) | parcial |
| CF | 18 | [linha 577](sources/constituicao.md#L577) | parcial |
| CF | 19 | [linha 587](sources/constituicao.md#L587) | parcial |
| CF | 20 | [linha 597](sources/constituicao.md#L597) | parcial |
| CF | 21 | [linha 625](sources/constituicao.md#L625) | parcial |
| CF | 22 | [linha 699](sources/constituicao.md#L699) | parcial |
| CF | 23 | [linha 763](sources/constituicao.md#L763) | parcial |
| CF | 24 | [linha 791](sources/constituicao.md#L791) | parcial |
| CF | 25 | [linha 835](sources/constituicao.md#L835) | texto |
| CF | 26 | [linha 843](sources/constituicao.md#L843) | texto |
| CF | 27 | [linha 853](sources/constituicao.md#L853) | texto |
| CF | 28 | [linha 863](sources/constituicao.md#L863) | texto |
| CF | 29 | [linha 871](sources/constituicao.md#L871) | texto |
| CF | 29-A | [linha 961](sources/constituicao.md#L961) | texto |
| CF | 30 | [linha 987](sources/constituicao.md#L987) | texto |
| CF | 31 | [linha 1007](sources/constituicao.md#L1007) | texto |
| CF | 32 | [linha 1021](sources/constituicao.md#L1021) | parcial |
| CF | 33 | [linha 1033](sources/constituicao.md#L1033) | texto |
| CF | 34 | [linha 1043](sources/constituicao.md#L1043) | parcial |
| CF | 35 | [linha 1073](sources/constituicao.md#L1073) | parcial |
| CF | 36 | [linha 1083](sources/constituicao.md#L1083) | parcial |
| CF | 37 | [linha 1105](sources/constituicao.md#L1105) | parcial |
| CF | 38 | [linha 1201](sources/constituicao.md#L1201) | parcial |
| CF | 39 | [linha 1217](sources/constituicao.md#L1217) | parcial |
| CF | 40 | [linha 1243](sources/constituicao.md#L1243) | texto |
| CF | 41 | [linha 1323](sources/constituicao.md#L1323) | parcial |
| CF | 42 | [linha 1343](sources/constituicao.md#L1343) | texto |
| CF | 43 | [linha 1353](sources/constituicao.md#L1353) | texto |
| CF | 44 | [linha 1383](sources/constituicao.md#L1383) | parcial |
| CF | 45 | [linha 1387](sources/constituicao.md#L1387) | parcial |
| CF | 46 | [linha 1393](sources/constituicao.md#L1393) | parcial |
| CF | 47 | [linha 1401](sources/constituicao.md#L1401) | parcial |
| CF | 48 | [linha 1405](sources/constituicao.md#L1405) | texto |
| CF | 49 | [linha 1437](sources/constituicao.md#L1437) | texto |
| CF | 50 | [linha 1475](sources/constituicao.md#L1475) | parcial |
| CF | 51 | [linha 1483](sources/constituicao.md#L1483) | texto |
| CF | 52 | [linha 1497](sources/constituicao.md#L1497) | texto |
| CF | 53 | [linha 1545](sources/constituicao.md#L1545) | texto |
| CF | 54 | [linha 1563](sources/constituicao.md#L1563) | texto |
| CF | 55 | [linha 1581](sources/constituicao.md#L1581) | texto |
| CF | 56 | [linha 1603](sources/constituicao.md#L1603) | texto |
| CF | 57 | [linha 1617](sources/constituicao.md#L1617) | parcial |
| CF | 58 | [linha 1649](sources/constituicao.md#L1649) | parcial |
| CF | 59 | [linha 1675](sources/constituicao.md#L1675) | parcial |
| CF | 60 | [linha 1695](sources/constituicao.md#L1695) | parcial |
| CF | 61 | [linha 1723](sources/constituicao.md#L1723) | parcial |
| CF | 62 | [linha 1745](sources/constituicao.md#L1745) | parcial |
| CF | 63 | [linha 1787](sources/constituicao.md#L1787) | parcial |
| CF | 64 | [linha 1793](sources/constituicao.md#L1793) | parcial |
| CF | 65 | [linha 1803](sources/constituicao.md#L1803) | parcial |
| CF | 66 | [linha 1807](sources/constituicao.md#L1807) | parcial |
| CF | 67 | [linha 1823](sources/constituicao.md#L1823) | parcial |
| CF | 68 | [linha 1825](sources/constituicao.md#L1825) | parcial |
| CF | 69 | [linha 1839](sources/constituicao.md#L1839) | parcial |
| CF | 70 | [linha 1843](sources/constituicao.md#L1843) | texto |
| CF | 71 | [linha 1847](sources/constituicao.md#L1847) | texto |
| CF | 72 | [linha 1879](sources/constituicao.md#L1879) | texto |
| CF | 73 | [linha 1885](sources/constituicao.md#L1885) | texto |
| CF | 74 | [linha 1907](sources/constituicao.md#L1907) | texto |
| CF | 75 | [linha 1921](sources/constituicao.md#L1921) | texto |
| CF | 76 | [linha 1929](sources/constituicao.md#L1929) | texto |
| CF | 77 | [linha 1931](sources/constituicao.md#L1931) | texto |
| CF | 78 | [linha 1943](sources/constituicao.md#L1943) | texto |
| CF | 79 | [linha 1947](sources/constituicao.md#L1947) | texto |
| CF | 80 | [linha 1951](sources/constituicao.md#L1951) | texto |
| CF | 81 | [linha 1953](sources/constituicao.md#L1953) | texto |
| CF | 82 | [linha 1959](sources/constituicao.md#L1959) | texto |
| CF | 83 | [linha 1961](sources/constituicao.md#L1961) | texto |
| CF | 84 | [linha 1965](sources/constituicao.md#L1965) | parcial |
| CF | 85 | [linha 2031](sources/constituicao.md#L2031) | texto |
| CF | 86 | [linha 2049](sources/constituicao.md#L2049) | texto |
| CF | 87 | [linha 2065](sources/constituicao.md#L2065) | texto |
| CF | 88 | [linha 2077](sources/constituicao.md#L2077) | texto |
| CF | 89 | [linha 2083](sources/constituicao.md#L2083) | texto |
| CF | 90 | [linha 2099](sources/constituicao.md#L2099) | texto |
| CF | 91 | [linha 2111](sources/constituicao.md#L2111) | texto |
| CF | 92 | [linha 2145](sources/constituicao.md#L2145) | texto |
| CF | 93 | [linha 2169](sources/constituicao.md#L2169) | texto |
| CF | 94 | [linha 2215](sources/constituicao.md#L2215) | texto |
| CF | 95 | [linha 2219](sources/constituicao.md#L2219) | texto |
| CF | 96 | [linha 2239](sources/constituicao.md#L2239) | texto |
| CF | 97 | [linha 2269](sources/constituicao.md#L2269) | texto |
| CF | 98 | [linha 2271](sources/constituicao.md#L2271) | texto |
| CF | 99 | [linha 2281](sources/constituicao.md#L2281) | texto |
| CF | 100 | [linha 2297](sources/constituicao.md#L2297) | texto |
| CF | 101 | [linha 2417](sources/constituicao.md#L2417) | texto |
| CF | 102 | [linha 2421](sources/constituicao.md#L2421) | texto |
| CF | 103 | [linha 2481](sources/constituicao.md#L2481) | texto |
| CF | 103-A | [linha 2509](sources/constituicao.md#L2509) | texto |
| CF | 103-B | [linha 2517](sources/constituicao.md#L2517) | texto |
| CF | 104 | [linha 2581](sources/constituicao.md#L2581) | texto |
| CF | 105 | [linha 2589](sources/constituicao.md#L2589) | texto |
| CF | 106 | [linha 2653](sources/constituicao.md#L2653) | texto |
| CF | 107 | [linha 2659](sources/constituicao.md#L2659) | texto |
| CF | 108 | [linha 2671](sources/constituicao.md#L2671) | texto |
| CF | 109 | [linha 2687](sources/constituicao.md#L2687) | texto |
| CF | 110 | [linha 2723](sources/constituicao.md#L2723) | texto |
| CF | 111 | [linha 2735](sources/constituicao.md#L2735) | texto |
| CF | 111-A | [linha 2745](sources/constituicao.md#L2745) | texto |
| CF | 112 | [linha 2761](sources/constituicao.md#L2761) | texto |
| CF | 113 | [linha 2763](sources/constituicao.md#L2763) | texto |
| CF | 114 | [linha 2765](sources/constituicao.md#L2765) | texto |
| CF | 115 | [linha 2791](sources/constituicao.md#L2791) | texto |
| CF | 116 | [linha 2801](sources/constituicao.md#L2801) | texto |
| CF | 117 | [linha 2805](sources/constituicao.md#L2805) | texto |
| CF | 118 | [linha 2809](sources/constituicao.md#L2809) | texto |
| CF | 119 | [linha 2819](sources/constituicao.md#L2819) | texto |
| CF | 120 | [linha 2831](sources/constituicao.md#L2831) | texto |
| CF | 121 | [linha 2847](sources/constituicao.md#L2847) | texto |
| CF | 122 | [linha 2869](sources/constituicao.md#L2869) | texto |
| CF | 123 | [linha 2875](sources/constituicao.md#L2875) | texto |
| CF | 124 | [linha 2883](sources/constituicao.md#L2883) | texto |
| CF | 125 | [linha 2889](sources/constituicao.md#L2889) | texto |
| CF | 126 | [linha 2905](sources/constituicao.md#L2905) | texto |
| CF | 127 | [linha 2915](sources/constituicao.md#L2915) | texto |
| CF | 128 | [linha 2929](sources/constituicao.md#L2929) | texto |
| CF | 129 | [linha 2977](sources/constituicao.md#L2977) | texto |
| CF | 130 | [linha 3007](sources/constituicao.md#L3007) | texto |
| CF | 130-A | [linha 3009](sources/constituicao.md#L3009) | texto |
| CF | 131 | [linha 3053](sources/constituicao.md#L3053) | texto |
| CF | 132 | [linha 3061](sources/constituicao.md#L3061) | texto |
| CF | 133 | [linha 3069](sources/constituicao.md#L3069) | texto |
| CF | 134 | [linha 3075](sources/constituicao.md#L3075) | texto |
| CF | 135 | [linha 3085](sources/constituicao.md#L3085) | texto |
| CF | 136 | [linha 3093](sources/constituicao.md#L3093) | texto |
| CF | 137 | [linha 3129](sources/constituicao.md#L3129) | texto |
| CF | 138 | [linha 3137](sources/constituicao.md#L3137) | texto |
| CF | 139 | [linha 3145](sources/constituicao.md#L3145) | texto |
| CF | 140 | [linha 3165](sources/constituicao.md#L3165) | texto |
| CF | 141 | [linha 3167](sources/constituicao.md#L3167) | texto |
| CF | 142 | [linha 3173](sources/constituicao.md#L3173) | parcial |
| CF | 143 | [linha 3201](sources/constituicao.md#L3201) | texto |
| CF | 144 | [linha 3209](sources/constituicao.md#L3209) | texto |
| CF | 145 | [linha 3263](sources/constituicao.md#L3263) | parcial |
| CF | 146 | [linha 3279](sources/constituicao.md#L3279) | texto |
| CF | 146-A | [linha 3313](sources/constituicao.md#L3313) | texto |
| CF | 147 | [linha 3315](sources/constituicao.md#L3315) | texto |
| CF | 148 | [linha 3317](sources/constituicao.md#L3317) | texto |
| CF | 149 | [linha 3325](sources/constituicao.md#L3325) | texto |
| CF | 149-A | [linha 3351](sources/constituicao.md#L3351) | texto |
| CF | 149-B | [linha 3355](sources/constituicao.md#L3355) | texto |
| CF | 149-C | [linha 3367](sources/constituicao.md#L3367) | texto |
| CF | 150 | [linha 3377](sources/constituicao.md#L3377) | texto |
| CF | 151 | [linha 3421](sources/constituicao.md#L3421) | texto |
| CF | 152 | [linha 3429](sources/constituicao.md#L3429) | texto |
| CF | 153 | [linha 3433](sources/constituicao.md#L3433) | texto |
| CF | 154 | [linha 3499](sources/constituicao.md#L3499) | texto |
| CF | 155 | [linha 3507](sources/constituicao.md#L3507) | texto |
| CF | 156 | [linha 3647](sources/constituicao.md#L3647) | texto |
| CF | 156-A | [linha 3689](sources/constituicao.md#L3689) | texto |
| CF | 156-B | [linha 3815](sources/constituicao.md#L3815) | texto |
| CF | 157 | [linha 3871](sources/constituicao.md#L3871) | texto |
| CF | 158 | [linha 3877](sources/constituicao.md#L3877) | texto |
| CF | 159 | [linha 3907](sources/constituicao.md#L3907) | texto |
| CF | 159-A | [linha 3935](sources/constituicao.md#L3935) | texto |
| CF | 160 | [linha 3957](sources/constituicao.md#L3957) | texto |
| CF | 161 | [linha 3967](sources/constituicao.md#L3967) | texto |
| CF | 162 | [linha 3977](sources/constituicao.md#L3977) | texto |
| CF | 163 | [linha 3985](sources/constituicao.md#L3985) | texto |
| CF | 163-A | [linha 4017](sources/constituicao.md#L4017) | texto |
| CF | 164 | [linha 4019](sources/constituicao.md#L4019) | texto |
| CF | 164-A | [linha 4027](sources/constituicao.md#L4027) | texto |
| CF | 165 | [linha 4033](sources/constituicao.md#L4033) | texto |
| CF | 166 | [linha 4103](sources/constituicao.md#L4103) | texto |
| CF | 166-A | [linha 4175](sources/constituicao.md#L4175) | texto |
| CF | 167 | [linha 4205](sources/constituicao.md#L4205) | texto |
| CF | 167-A | [linha 4249](sources/constituicao.md#L4249) | texto |
| CF | 167-B | [linha 4305](sources/constituicao.md#L4305) | texto |
| CF | 167-C | [linha 4307](sources/constituicao.md#L4307) | texto |
| CF | 167-D | [linha 4309](sources/constituicao.md#L4309) | texto |
| CF | 167-E | [linha 4313](sources/constituicao.md#L4313) | texto |
| CF | 167-F | [linha 4315](sources/constituicao.md#L4315) | texto |
| CF | 167-G | [linha 4331](sources/constituicao.md#L4331) | texto |
| CF | 168 | [linha 4339](sources/constituicao.md#L4339) | texto |
| CF | 169 | [linha 4345](sources/constituicao.md#L4345) | texto |
| CF | 170 | [linha 4373](sources/constituicao.md#L4373) | texto |
| CF | 171 | [linha 4395](sources/constituicao.md#L4395) | texto |
| CF | 172 | [linha 4397](sources/constituicao.md#L4397) | texto |
| CF | 173 | [linha 4399](sources/constituicao.md#L4399) | texto |
| CF | 174 | [linha 4421](sources/constituicao.md#L4421) | texto |
| CF | 175 | [linha 4431](sources/constituicao.md#L4431) | texto |
| CF | 176 | [linha 4443](sources/constituicao.md#L4443) | texto |
| CF | 177 | [linha 4453](sources/constituicao.md#L4453) | texto |
| CF | 178 | [linha 4495](sources/constituicao.md#L4495) | texto |
| CF | 179 | [linha 4499](sources/constituicao.md#L4499) | texto |
| CF | 180 | [linha 4501](sources/constituicao.md#L4501) | texto |
| CF | 181 | [linha 4503](sources/constituicao.md#L4503) | texto |
| CF | 182 | [linha 4507](sources/constituicao.md#L4507) | texto |
| CF | 183 | [linha 4523](sources/constituicao.md#L4523) | texto |
| CF | 184 | [linha 4533](sources/constituicao.md#L4533) | texto |
| CF | 185 | [linha 4545](sources/constituicao.md#L4545) | texto |
| CF | 186 | [linha 4553](sources/constituicao.md#L4553) | texto |
| CF | 187 | [linha 4563](sources/constituicao.md#L4563) | texto |
| CF | 188 | [linha 4585](sources/constituicao.md#L4585) | texto |
| CF | 189 | [linha 4591](sources/constituicao.md#L4591) | texto |
| CF | 190 | [linha 4595](sources/constituicao.md#L4595) | texto |
| CF | 191 | [linha 4597](sources/constituicao.md#L4597) | texto |
| CF | 192 | [linha 4603](sources/constituicao.md#L4603) | texto |
| CF | 193 | [linha 4635](sources/constituicao.md#L4635) | texto |
| CF | 194 | [linha 4643](sources/constituicao.md#L4643) | texto |
| CF | 195 | [linha 4661](sources/constituicao.md#L4661) | texto |
| CF | 196 | [linha 4719](sources/constituicao.md#L4719) | texto |
| CF | 197 | [linha 4721](sources/constituicao.md#L4721) | texto |
| CF | 198 | [linha 4723](sources/constituicao.md#L4723) | texto |
| CF | 199 | [linha 4781](sources/constituicao.md#L4781) | texto |
| CF | 200 | [linha 4791](sources/constituicao.md#L4791) | texto |
| CF | 201 | [linha 4811](sources/constituicao.md#L4811) | texto |
| CF | 202 | [linha 4867](sources/constituicao.md#L4867) | texto |
| CF | 203 | [linha 4883](sources/constituicao.md#L4883) | texto |
| CF | 204 | [linha 4897](sources/constituicao.md#L4897) | texto |
| CF | 205 | [linha 4915](sources/constituicao.md#L4915) | texto |
| CF | 206 | [linha 4917](sources/constituicao.md#L4917) | texto |
| CF | 207 | [linha 4939](sources/constituicao.md#L4939) | texto |
| CF | 208 | [linha 4945](sources/constituicao.md#L4945) | texto |
| CF | 209 | [linha 4967](sources/constituicao.md#L4967) | texto |
| CF | 210 | [linha 4973](sources/constituicao.md#L4973) | texto |
| CF | 211 | [linha 4979](sources/constituicao.md#L4979) | texto |
| CF | 212 | [linha 4995](sources/constituicao.md#L4995) | texto |
| CF | 212-A | [linha 5015](sources/constituicao.md#L5015) | texto |
| CF | 213 | [linha 5081](sources/constituicao.md#L5081) | texto |
| CF | 214 | [linha 5091](sources/constituicao.md#L5091) | texto |
| CF | 215 | [linha 5107](sources/constituicao.md#L5107) | texto |
| CF | 216 | [linha 5125](sources/constituicao.md#L5125) | texto |
| CF | 216-A | [linha 5155](sources/constituicao.md#L5155) | texto |
| CF | 217 | [linha 5209](sources/constituicao.md#L5209) | texto |
| CF | 218 | [linha 5229](sources/constituicao.md#L5229) | texto |
| CF | 219 | [linha 5245](sources/constituicao.md#L5245) | texto |
| CF | 219-A | [linha 5249](sources/constituicao.md#L5249) | texto |
| CF | 219-B | [linha 5251](sources/constituicao.md#L5251) | texto |
| CF | 220 | [linha 5259](sources/constituicao.md#L5259) | texto |
| CF | 221 | [linha 5277](sources/constituicao.md#L5277) | texto |
| CF | 222 | [linha 5287](sources/constituicao.md#L5287) | texto |
| CF | 223 | [linha 5299](sources/constituicao.md#L5299) | texto |
| CF | 224 | [linha 5311](sources/constituicao.md#L5311) | texto |
| CF | 225 | [linha 5315](sources/constituicao.md#L5315) | texto |
| CF | 226 | [linha 5351](sources/constituicao.md#L5351) | texto |
| CF | 227 | [linha 5369](sources/constituicao.md#L5369) | texto |
| CF | 228 | [linha 5409](sources/constituicao.md#L5409) | texto |
| CF | 229 | [linha 5411](sources/constituicao.md#L5411) | texto |
| CF | 230 | [linha 5413](sources/constituicao.md#L5413) | texto |
| CF | 231 | [linha 5421](sources/constituicao.md#L5421) | texto |
| CF | 232 | [linha 5437](sources/constituicao.md#L5437) | texto |
| CF | 233 | [linha 5441](sources/constituicao.md#L5441) | texto |
| CF | 234 | [linha 5443](sources/constituicao.md#L5443) | texto |
| CF | 235 | [linha 5445](sources/constituicao.md#L5445) | texto |
| CF | 236 | [linha 5477](sources/constituicao.md#L5477) | texto |
| CF | 237 | [linha 5485](sources/constituicao.md#L5485) | texto |
| CF | 238 | [linha 5487](sources/constituicao.md#L5487) | texto |
| CF | 239 | [linha 5489](sources/constituicao.md#L5489) | texto |
| CF | 240 | [linha 5503](sources/constituicao.md#L5503) | texto |
| CF | 241 | [linha 5505](sources/constituicao.md#L5505) | texto |
| CF | 242 | [linha 5507](sources/constituicao.md#L5507) | texto |
| CF | 243 | [linha 5513](sources/constituicao.md#L5513) | texto |
| CF | 244 | [linha 5517](sources/constituicao.md#L5517) | texto |
| CF | 245 | [linha 5519](sources/constituicao.md#L5519) | texto |
| CF | 246 | [linha 5521](sources/constituicao.md#L5521) | texto |
| CF | 247 | [linha 5523](sources/constituicao.md#L5523) | texto |
| CF | 248 | [linha 5527](sources/constituicao.md#L5527) | texto |
| CF | 249 | [linha 5529](sources/constituicao.md#L5529) | texto |
| CF | 250 | [linha 5531](sources/constituicao.md#L5531) | texto |
| ADCT | 1 | [linha 5545](sources/constituicao.md#L5545) | texto |
| ADCT | 2 | [linha 5547](sources/constituicao.md#L5547) | texto |
| ADCT | 3 | [linha 5553](sources/constituicao.md#L5553) | texto |
| ADCT | 4 | [linha 5555](sources/constituicao.md#L5555) | texto |
| ADCT | 5 | [linha 5565](sources/constituicao.md#L5565) | texto |
| ADCT | 6 | [linha 5577](sources/constituicao.md#L5577) | texto |
| ADCT | 7 | [linha 5583](sources/constituicao.md#L5583) | texto |
| ADCT | 8 | [linha 5585](sources/constituicao.md#L5585) | texto |
| ADCT | 9 | [linha 5597](sources/constituicao.md#L5597) | texto |
| ADCT | 10 | [linha 5601](sources/constituicao.md#L5601) | texto |
| ADCT | 11 | [linha 5617](sources/constituicao.md#L5617) | texto |
| ADCT | 12 | [linha 5621](sources/constituicao.md#L5621) | texto |
| ADCT | 13 | [linha 5633](sources/constituicao.md#L5633) | texto |
| ADCT | 14 | [linha 5657](sources/constituicao.md#L5657) | texto |
| ADCT | 15 | [linha 5667](sources/constituicao.md#L5667) | texto |
| ADCT | 16 | [linha 5669](sources/constituicao.md#L5669) | texto |
| ADCT | 17 | [linha 5677](sources/constituicao.md#L5677) | texto |
| ADCT | 18 | [linha 5683](sources/constituicao.md#L5683) | texto |
| ADCT | 18-A | [linha 5685](sources/constituicao.md#L5685) | texto |
| ADCT | 19 | [linha 5687](sources/constituicao.md#L5687) | texto |
| ADCT | 20 | [linha 5695](sources/constituicao.md#L5695) | texto |
| ADCT | 21 | [linha 5697](sources/constituicao.md#L5697) | texto |
| ADCT | 22 | [linha 5701](sources/constituicao.md#L5701) | texto |
| ADCT | 23 | [linha 5703](sources/constituicao.md#L5703) | texto |
| ADCT | 24 | [linha 5707](sources/constituicao.md#L5707) | texto |
| ADCT | 25 | [linha 5709](sources/constituicao.md#L5709) | texto |
| ADCT | 26 | [linha 5725](sources/constituicao.md#L5725) | texto |
| ADCT | 27 | [linha 5731](sources/constituicao.md#L5731) | texto |
| ADCT | 28 | [linha 5759](sources/constituicao.md#L5759) | texto |
| ADCT | 29 | [linha 5763](sources/constituicao.md#L5763) | texto |
| ADCT | 30 | [linha 5775](sources/constituicao.md#L5775) | texto |
| ADCT | 31 | [linha 5777](sources/constituicao.md#L5777) | texto |
| ADCT | 32 | [linha 5779](sources/constituicao.md#L5779) | texto |
| ADCT | 33 | [linha 5781](sources/constituicao.md#L5781) | texto |
| ADCT | 34 | [linha 5785](sources/constituicao.md#L5785) | texto |
| ADCT | 35 | [linha 5823](sources/constituicao.md#L5823) | texto |
| ADCT | 36 | [linha 5845](sources/constituicao.md#L5845) | texto |
| ADCT | 37 | [linha 5847](sources/constituicao.md#L5847) | texto |
| ADCT | 38 | [linha 5849](sources/constituicao.md#L5849) | texto |
| ADCT | 39 | [linha 5861](sources/constituicao.md#L5861) | texto |
| ADCT | 40 | [linha 5865](sources/constituicao.md#L5865) | texto |
| ADCT | 41 | [linha 5869](sources/constituicao.md#L5869) | texto |
| ADCT | 42 | [linha 5877](sources/constituicao.md#L5877) | texto |
| ADCT | 43 | [linha 5885](sources/constituicao.md#L5885) | texto |
| ADCT | 44 | [linha 5887](sources/constituicao.md#L5887) | texto |
| ADCT | 45 | [linha 5895](sources/constituicao.md#L5895) | texto |
| ADCT | 46 | [linha 5899](sources/constituicao.md#L5899) | texto |
| ADCT | 47 | [linha 5911](sources/constituicao.md#L5911) | texto |
| ADCT | 48 | [linha 5941](sources/constituicao.md#L5941) | texto |
| ADCT | 49 | [linha 5943](sources/constituicao.md#L5943) | texto |
| ADCT | 50 | [linha 5953](sources/constituicao.md#L5953) | texto |
| ADCT | 51 | [linha 5955](sources/constituicao.md#L5955) | texto |
| ADCT | 52 | [linha 5963](sources/constituicao.md#L5963) | texto |
| ADCT | 53 | [linha 5971](sources/constituicao.md#L5971) | texto |
| ADCT | 54 | [linha 5987](sources/constituicao.md#L5987) | texto |
| ADCT | 54-A | [linha 5995](sources/constituicao.md#L5995) | texto |
| ADCT | 55 | [linha 5997](sources/constituicao.md#L5997) | texto |
| ADCT | 56 | [linha 5999](sources/constituicao.md#L5999) | texto |
| ADCT | 57 | [linha 6001](sources/constituicao.md#L6001) | texto |
| ADCT | 58 | [linha 6011](sources/constituicao.md#L6011) | texto |
| ADCT | 59 | [linha 6015](sources/constituicao.md#L6015) | texto |
| ADCT | 60 | [linha 6019](sources/constituicao.md#L6019) | texto |
| ADCT | 60-A | [linha 6057](sources/constituicao.md#L6057) | texto |
| ADCT | 61 | [linha 6059](sources/constituicao.md#L6059) | texto |
| ADCT | 62 | [linha 6061](sources/constituicao.md#L6061) | texto |
| ADCT | 63 | [linha 6063](sources/constituicao.md#L6063) | texto |
| ADCT | 64 | [linha 6067](sources/constituicao.md#L6067) | texto |
| ADCT | 65 | [linha 6069](sources/constituicao.md#L6069) | texto |
| ADCT | 66 | [linha 6071](sources/constituicao.md#L6071) | texto |
| ADCT | 67 | [linha 6073](sources/constituicao.md#L6073) | texto |
| ADCT | 68 | [linha 6075](sources/constituicao.md#L6075) | texto |
| ADCT | 69 | [linha 6077](sources/constituicao.md#L6077) | texto |
| ADCT | 70 | [linha 6079](sources/constituicao.md#L6079) | texto |
| ADCT | 71 | [linha 6081](sources/constituicao.md#L6081) | texto |
| ADCT | 72 | [linha 6089](sources/constituicao.md#L6089) | texto |
| ADCT | 73 | [linha 6113](sources/constituicao.md#L6113) | texto |
| ADCT | 74 | [linha 6115](sources/constituicao.md#L6115) | texto |
| ADCT | 75 | [linha 6125](sources/constituicao.md#L6125) | texto |
| ADCT | 76 | [linha 6133](sources/constituicao.md#L6133) | texto |
| ADCT | 76-A | [linha 6147](sources/constituicao.md#L6147) | texto |
| ADCT | 76-B | [linha 6161](sources/constituicao.md#L6161) | texto |
| ADCT | 77 | [linha 6179](sources/constituicao.md#L6179) | texto |
| ADCT | 78 | [linha 6199](sources/constituicao.md#L6199) | texto |
| ADCT | 79 | [linha 6209](sources/constituicao.md#L6209) | texto |
| ADCT | 80 | [linha 6213](sources/constituicao.md#L6213) | texto |
| ADCT | 81 | [linha 6231](sources/constituicao.md#L6231) | texto |
| ADCT | 82 | [linha 6239](sources/constituicao.md#L6239) | texto |
| ADCT | 83 | [linha 6245](sources/constituicao.md#L6245) | texto |
| ADCT | 84 | [linha 6247](sources/constituicao.md#L6247) | texto |
| ADCT | 85 | [linha 6265](sources/constituicao.md#L6265) | texto |
| ADCT | 86 | [linha 6289](sources/constituicao.md#L6289) | texto |
| ADCT | 87 | [linha 6303](sources/constituicao.md#L6303) | texto |
| ADCT | 88 | [linha 6311](sources/constituicao.md#L6311) | texto |
| ADCT | 89 | [linha 6317](sources/constituicao.md#L6317) | texto |
| ADCT | 90 | [linha 6323](sources/constituicao.md#L6323) | texto |
| ADCT | 91 | [linha 6329](sources/constituicao.md#L6329) | texto |
| ADCT | 92 | [linha 6331](sources/constituicao.md#L6331) | texto |
| ADCT | 92-A | [linha 6333](sources/constituicao.md#L6333) | texto |
| ADCT | 92-B | [linha 6335](sources/constituicao.md#L6335) | texto |
| ADCT | 93 | [linha 6355](sources/constituicao.md#L6355) | texto |
| ADCT | 94 | [linha 6357](sources/constituicao.md#L6357) | texto |
| ADCT | 95 | [linha 6359](sources/constituicao.md#L6359) | texto |
| ADCT | 96 | [linha 6361](sources/constituicao.md#L6361) | texto |
| ADCT | 97 | [linha 6363](sources/constituicao.md#L6363) | texto |
| ADCT | 98 | [linha 6465](sources/constituicao.md#L6465) | texto |
| ADCT | 99 | [linha 6471](sources/constituicao.md#L6471) | texto |
| ADCT | 100 | [linha 6483](sources/constituicao.md#L6483) | texto |
| ADCT | 101 | [linha 6485](sources/constituicao.md#L6485) | texto |
| ADCT | 102 | [linha 6523](sources/constituicao.md#L6523) | texto |
| ADCT | 103 | [linha 6529](sources/constituicao.md#L6529) | texto |
| ADCT | 104 | [linha 6533](sources/constituicao.md#L6533) | texto |
| ADCT | 105 | [linha 6545](sources/constituicao.md#L6545) | texto |
| ADCT | 106 | [linha 6553](sources/constituicao.md#L6553) | texto |
| ADCT | 107 | [linha 6555](sources/constituicao.md#L6555) | texto |
| ADCT | 107-A | [linha 6557](sources/constituicao.md#L6557) | texto |
| ADCT | 108 | [linha 6591](sources/constituicao.md#L6591) | texto |
| ADCT | 109 | [linha 6593](sources/constituicao.md#L6593) | texto |
| ADCT | 110 | [linha 6595](sources/constituicao.md#L6595) | texto |
| ADCT | 111 | [linha 6597](sources/constituicao.md#L6597) | texto |
| ADCT | 111-A | [linha 6599](sources/constituicao.md#L6599) | texto |
| ADCT | 112 | [linha 6601](sources/constituicao.md#L6601) | texto |
| ADCT | 113 | [linha 6603](sources/constituicao.md#L6603) | texto |
| ADCT | 114 | [linha 6605](sources/constituicao.md#L6605) | texto |
| ADCT | 115 | [linha 6607](sources/constituicao.md#L6607) | texto |
| ADCT | 116 | [linha 6623](sources/constituicao.md#L6623) | texto |
| ADCT | 116-A | [linha 6689](sources/constituicao.md#L6689) | texto |
| ADCT | 117 | [linha 6693](sources/constituicao.md#L6693) | texto |
| ADCT | 118 | [linha 6701](sources/constituicao.md#L6701) | texto |
| ADCT | 119 | [linha 6703](sources/constituicao.md#L6703) | texto |
| ADCT | 120 | [linha 6707](sources/constituicao.md#L6707) | texto |
| ADCT | 121 | [linha 6727](sources/constituicao.md#L6727) | texto |
| ADCT | 122 | [linha 6731](sources/constituicao.md#L6731) | texto |
| ADCT | 123 | [linha 6733](sources/constituicao.md#L6733) | texto |
| ADCT | 124 | [linha 6735](sources/constituicao.md#L6735) | texto |
| ADCT | 125 | [linha 6739](sources/constituicao.md#L6739) | texto |
| ADCT | 126 | [linha 6753](sources/constituicao.md#L6753) | texto |
| ADCT | 127 | [linha 6769](sources/constituicao.md#L6769) | texto |
| ADCT | 128 | [linha 6773](sources/constituicao.md#L6773) | texto |
| ADCT | 129 | [linha 6789](sources/constituicao.md#L6789) | texto |
| ADCT | 130 | [linha 6791](sources/constituicao.md#L6791) | texto |
| ADCT | 131 | [linha 6853](sources/constituicao.md#L6853) | texto |
| ADCT | 132 | [linha 6903](sources/constituicao.md#L6903) | texto |
| ADCT | 133 | [linha 6919](sources/constituicao.md#L6919) | texto |
| ADCT | 134 | [linha 6921](sources/constituicao.md#L6921) | texto |
| ADCT | 135 | [linha 6949](sources/constituicao.md#L6949) | texto |
| ADCT | 136 | [linha 6951](sources/constituicao.md#L6951) | texto |
| ADCT | 137 | [linha 6963](sources/constituicao.md#L6963) | texto |
| ADCT | 138 | [linha 6965](sources/constituicao.md#L6965) | texto |
