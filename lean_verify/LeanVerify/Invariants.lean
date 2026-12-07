import LeanVerify.Transitions
namespace LeanVerify
def malta_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= malta_sovereign_aiQuotaCap
end LeanVerify
