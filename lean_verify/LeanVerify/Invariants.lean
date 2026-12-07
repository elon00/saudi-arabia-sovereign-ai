import LeanVerify.Transitions
namespace LeanVerify
def saudi_arabia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= saudi_arabia_sovereign_aiQuotaCap
end LeanVerify
