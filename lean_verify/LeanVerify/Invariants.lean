import LeanVerify.Transitions
namespace LeanVerify
def djibouti_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= djibouti_sovereign_aiQuotaCap
end LeanVerify
