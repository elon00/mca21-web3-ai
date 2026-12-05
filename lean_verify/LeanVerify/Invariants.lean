import LeanVerify.Transitions
namespace LeanVerify
def mca21_web3_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= mca21_web3_aiQuotaCap
end LeanVerify
