import LeanVerify.Transitions
namespace LeanVerify
def tonga_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= tonga_sovereign_aiQuotaCap
end LeanVerify
