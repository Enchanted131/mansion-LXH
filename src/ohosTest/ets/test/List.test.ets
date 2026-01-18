import cartTest from './cart.test'
import practiceTest from './practice.test'
import IndexTest from './Index.test'
import abilityTest from './Ability.test';

export default function testsuite() {
  abilityTest();
  IndexTest()
  practiceTest()
  cartTest()
}