import Foundation

struct FactsData {
    static let facts: [EconomicsFact] = [
        // MARK: - Microeconomics (75 facts)

        // Supply and Demand
        EconomicsFact(category: .microeconomics, fact: "The law of demand states that as the price of a good increases, the quantity demanded decreases, all else being equal.", learnMoreURL: "https://en.wikipedia.org/wiki/Law_of_demand"),
        EconomicsFact(category: .microeconomics, fact: "Opportunity cost is the value of the next best alternative foregone when making a decision.", learnMoreURL: "https://en.wikipedia.org/wiki/Opportunity_cost"),
        EconomicsFact(category: .microeconomics, fact: "The law of supply states that as the price of a good increases, the quantity supplied increases, all else being equal.", learnMoreURL: "https://en.wikipedia.org/wiki/Law_of_supply"),
        EconomicsFact(category: .microeconomics, fact: "Market equilibrium occurs where supply and demand curves intersect, determining both price and quantity.", learnMoreURL: "https://en.wikipedia.org/wiki/Economic_equilibrium"),
        EconomicsFact(category: .microeconomics, fact: "A price ceiling set below equilibrium creates shortages, as demand exceeds supply at the controlled price.", learnMoreURL: "https://en.wikipedia.org/wiki/Price_ceiling"),
        EconomicsFact(category: .microeconomics, fact: "A price floor set above equilibrium creates surpluses, as supply exceeds demand at the controlled price.", learnMoreURL: "https://en.wikipedia.org/wiki/Price_floor"),
        EconomicsFact(category: .microeconomics, fact: "A shift in demand occurs when factors other than price change, such as income, tastes, or prices of related goods.", learnMoreURL: "https://en.wikipedia.org/wiki/Demand_curve"),
        EconomicsFact(category: .microeconomics, fact: "Substitute goods are products that can replace each other—when the price of one rises, demand for the other increases.", learnMoreURL: "https://en.wikipedia.org/wiki/Substitute_good"),
        EconomicsFact(category: .microeconomics, fact: "Complementary goods are products used together—when the price of one rises, demand for the other falls.", learnMoreURL: "https://en.wikipedia.org/wiki/Complementary_good"),
        EconomicsFact(category: .microeconomics, fact: "Normal goods see increased demand as income rises, while inferior goods see decreased demand as income rises.", learnMoreURL: "https://en.wikipedia.org/wiki/Normal_good"),

        // Elasticity
        EconomicsFact(category: .microeconomics, fact: "Price elasticity measures how sensitive demand is to price changes—essential goods like insulin are inelastic.", learnMoreURL: "https://en.wikipedia.org/wiki/Price_elasticity_of_demand"),
        EconomicsFact(category: .microeconomics, fact: "Income elasticity of demand measures how demand changes as consumer income changes.", learnMoreURL: "https://en.wikipedia.org/wiki/Income_elasticity_of_demand"),
        EconomicsFact(category: .microeconomics, fact: "Cross-price elasticity measures how the demand for one good responds to price changes in another good.", learnMoreURL: "https://en.wikipedia.org/wiki/Cross_elasticity_of_demand"),
        EconomicsFact(category: .microeconomics, fact: "Perfectly inelastic demand means quantity demanded doesn't change regardless of price—life-saving medications often exhibit this.", learnMoreURL: "https://en.wikipedia.org/wiki/Price_elasticity_of_demand"),
        EconomicsFact(category: .microeconomics, fact: "Elastic demand means a small price change causes a large change in quantity demanded—luxury goods are often elastic.", learnMoreURL: "https://en.wikipedia.org/wiki/Price_elasticity_of_demand"),
        EconomicsFact(category: .microeconomics, fact: "Price elasticity of supply measures how responsive producers are to price changes—perishable goods have inelastic supply.", learnMoreURL: "https://en.wikipedia.org/wiki/Price_elasticity_of_supply"),

        // Market Structures
        EconomicsFact(category: .microeconomics, fact: "A monopoly occurs when a single seller dominates a market, often leading to higher prices and reduced output.", learnMoreURL: "https://en.wikipedia.org/wiki/Monopoly"),
        EconomicsFact(category: .microeconomics, fact: "Perfect competition features many small firms, identical products, and no barriers to entry—agricultural markets come close.", learnMoreURL: "https://en.wikipedia.org/wiki/Perfect_competition"),
        EconomicsFact(category: .microeconomics, fact: "Monopolistic competition has many firms selling differentiated products—restaurants and clothing stores are examples.", learnMoreURL: "https://en.wikipedia.org/wiki/Monopolistic_competition"),
        EconomicsFact(category: .microeconomics, fact: "An oligopoly is a market dominated by a few large firms—the airline and smartphone industries are examples.", learnMoreURL: "https://en.wikipedia.org/wiki/Oligopoly"),
        EconomicsFact(category: .microeconomics, fact: "A natural monopoly occurs when economies of scale make single-firm production most efficient—utilities are classic examples.", learnMoreURL: "https://en.wikipedia.org/wiki/Natural_monopoly"),
        EconomicsFact(category: .microeconomics, fact: "Barriers to entry protect existing firms from competition—patents, high capital costs, and regulations are common barriers.", learnMoreURL: "https://en.wikipedia.org/wiki/Barriers_to_entry"),
        EconomicsFact(category: .microeconomics, fact: "A monopsony is a market with only one buyer—some labor markets in company towns historically exhibited this.", learnMoreURL: "https://en.wikipedia.org/wiki/Monopsony"),
        EconomicsFact(category: .microeconomics, fact: "Price discrimination occurs when firms charge different prices to different customers for the same product.", learnMoreURL: "https://en.wikipedia.org/wiki/Price_discrimination"),

        // Costs and Production
        EconomicsFact(category: .microeconomics, fact: "Marginal cost is the additional cost of producing one more unit—firms maximize profit where marginal cost equals marginal revenue.", learnMoreURL: "https://en.wikipedia.org/wiki/Marginal_cost"),
        EconomicsFact(category: .microeconomics, fact: "Fixed costs don't change with output level, while variable costs increase as production increases.", learnMoreURL: "https://en.wikipedia.org/wiki/Fixed_cost"),
        EconomicsFact(category: .microeconomics, fact: "Economies of scale occur when average costs fall as production increases—large factories often benefit from this.", learnMoreURL: "https://en.wikipedia.org/wiki/Economies_of_scale"),
        EconomicsFact(category: .microeconomics, fact: "Diseconomies of scale occur when average costs rise as production grows too large, often due to coordination problems.", learnMoreURL: "https://en.wikipedia.org/wiki/Diseconomies_of_scale"),
        EconomicsFact(category: .microeconomics, fact: "Sunk costs are past expenditures that cannot be recovered and should not influence future decisions—though people often let them.", learnMoreURL: "https://en.wikipedia.org/wiki/Sunk_cost"),
        EconomicsFact(category: .microeconomics, fact: "The law of diminishing returns states that adding more of one input while holding others constant eventually yields smaller increases in output.", learnMoreURL: "https://en.wikipedia.org/wiki/Diminishing_returns"),
        EconomicsFact(category: .microeconomics, fact: "Average total cost is total cost divided by quantity produced—firms operate most efficiently at minimum ATC.", learnMoreURL: "https://en.wikipedia.org/wiki/Average_cost"),
        EconomicsFact(category: .microeconomics, fact: "A firm's shutdown point occurs where price falls below average variable cost—at this point, it loses less by not producing.", learnMoreURL: "https://en.wikipedia.org/wiki/Shutdown_(economics)"),

        // Consumer Theory and Utility
        EconomicsFact(category: .microeconomics, fact: "Consumer surplus is the difference between what consumers are willing to pay and what they actually pay.", learnMoreURL: "https://en.wikipedia.org/wiki/Consumer_surplus"),
        EconomicsFact(category: .microeconomics, fact: "The marginal utility of a good decreases as you consume more of it—your 10th slice of pizza is less satisfying than your 1st.", learnMoreURL: "https://en.wikipedia.org/wiki/Marginal_utility"),
        EconomicsFact(category: .microeconomics, fact: "Producer surplus is the difference between the market price and the minimum price a seller would accept.", learnMoreURL: "https://en.wikipedia.org/wiki/Producer_surplus"),
        EconomicsFact(category: .microeconomics, fact: "Indifference curves show combinations of goods that give a consumer equal satisfaction.", learnMoreURL: "https://en.wikipedia.org/wiki/Indifference_curve"),
        EconomicsFact(category: .microeconomics, fact: "The budget constraint shows all combinations of goods a consumer can afford given their income and prices.", learnMoreURL: "https://en.wikipedia.org/wiki/Budget_constraint"),
        EconomicsFact(category: .microeconomics, fact: "Utility maximization occurs where the marginal utility per dollar spent is equal across all goods.", learnMoreURL: "https://en.wikipedia.org/wiki/Utility_maximization_problem"),
        EconomicsFact(category: .microeconomics, fact: "The substitution effect describes how consumers switch to cheaper alternatives when a good's price rises.", learnMoreURL: "https://en.wikipedia.org/wiki/Substitution_effect"),
        EconomicsFact(category: .microeconomics, fact: "The income effect describes how price changes affect consumers' real purchasing power.", learnMoreURL: "https://en.wikipedia.org/wiki/Consumer_choice"),
        EconomicsFact(category: .microeconomics, fact: "A Giffen good is a rare exception where demand increases as price increases due to a dominant income effect.", learnMoreURL: "https://en.wikipedia.org/wiki/Giffen_good"),
        EconomicsFact(category: .microeconomics, fact: "Veblen goods are luxury items where higher prices increase demand because they signal status.", learnMoreURL: "https://en.wikipedia.org/wiki/Veblen_good"),

        // Game Theory
        EconomicsFact(category: .microeconomics, fact: "Game theory studies strategic interactions where one person's outcome depends on others' choices.", learnMoreURL: "https://en.wikipedia.org/wiki/Game_theory"),
        EconomicsFact(category: .microeconomics, fact: "The Prisoner's Dilemma shows why rational individuals might not cooperate even when it's in their mutual interest.", learnMoreURL: "https://en.wikipedia.org/wiki/Prisoner%27s_dilemma"),
        EconomicsFact(category: .microeconomics, fact: "A Nash equilibrium occurs when no player can benefit by changing their strategy while others keep theirs unchanged.", learnMoreURL: "https://en.wikipedia.org/wiki/Nash_equilibrium"),
        EconomicsFact(category: .microeconomics, fact: "A dominant strategy is one that is best regardless of what other players do.", learnMoreURL: "https://en.wikipedia.org/wiki/Dominant_strategy"),
        EconomicsFact(category: .microeconomics, fact: "Zero-sum games are situations where one player's gain equals another's loss—poker is a classic example.", learnMoreURL: "https://en.wikipedia.org/wiki/Zero-sum_game"),
        EconomicsFact(category: .microeconomics, fact: "Tit-for-tat is a game theory strategy that cooperates first, then mirrors the opponent's previous move.", learnMoreURL: "https://en.wikipedia.org/wiki/Tit_for_tat"),
        EconomicsFact(category: .microeconomics, fact: "The tragedy of the commons occurs when individuals overuse shared resources because the costs are distributed among all users.", learnMoreURL: "https://en.wikipedia.org/wiki/Tragedy_of_the_commons"),

        // Behavioral Economics
        EconomicsFact(category: .microeconomics, fact: "Loss aversion means people feel losses about twice as strongly as equivalent gains.", learnMoreURL: "https://en.wikipedia.org/wiki/Loss_aversion"),
        EconomicsFact(category: .microeconomics, fact: "Anchoring bias causes people to rely too heavily on the first piece of information they receive.", learnMoreURL: "https://en.wikipedia.org/wiki/Anchoring_(cognitive_bias)"),
        EconomicsFact(category: .microeconomics, fact: "The endowment effect makes people value things they own more highly than identical things they don't own.", learnMoreURL: "https://en.wikipedia.org/wiki/Endowment_effect"),
        EconomicsFact(category: .microeconomics, fact: "Bounded rationality recognizes that people make satisfactory rather than optimal decisions due to limited information and cognitive capacity.", learnMoreURL: "https://en.wikipedia.org/wiki/Bounded_rationality"),
        EconomicsFact(category: .microeconomics, fact: "Mental accounting describes how people treat money differently depending on its source or intended use.", learnMoreURL: "https://en.wikipedia.org/wiki/Mental_accounting"),
        EconomicsFact(category: .microeconomics, fact: "Nudge theory suggests small design changes can influence behavior without restricting choices.", learnMoreURL: "https://en.wikipedia.org/wiki/Nudge_theory"),
        EconomicsFact(category: .microeconomics, fact: "Present bias leads people to give stronger weight to immediate payoffs over future ones.", learnMoreURL: "https://en.wikipedia.org/wiki/Present_bias"),
        EconomicsFact(category: .microeconomics, fact: "The sunk cost fallacy makes people continue investing in something because of previously invested resources.", learnMoreURL: "https://en.wikipedia.org/wiki/Sunk_cost"),

        // Labor Markets
        EconomicsFact(category: .microeconomics, fact: "The marginal product of labor is the additional output from hiring one more worker.", learnMoreURL: "https://en.wikipedia.org/wiki/Marginal_product_of_labor"),
        EconomicsFact(category: .microeconomics, fact: "Human capital refers to the economic value of a worker's skills, knowledge, and experience.", learnMoreURL: "https://en.wikipedia.org/wiki/Human_capital"),
        EconomicsFact(category: .microeconomics, fact: "The labor-leisure tradeoff describes how workers balance earning income against enjoying free time.", learnMoreURL: "https://en.wikipedia.org/wiki/Labour_supply"),
        EconomicsFact(category: .microeconomics, fact: "Efficiency wages are above-market wages paid to increase worker productivity and reduce turnover.", learnMoreURL: "https://en.wikipedia.org/wiki/Efficiency_wage"),
        EconomicsFact(category: .microeconomics, fact: "Compensating differentials explain wage differences based on non-monetary job characteristics like risk or location.", learnMoreURL: "https://en.wikipedia.org/wiki/Compensating_differential"),
        EconomicsFact(category: .microeconomics, fact: "The backward-bending labor supply curve suggests that at high wages, workers may choose more leisure over additional income.", learnMoreURL: "https://en.wikipedia.org/wiki/Backward_bending_supply_curve_of_labour"),
        EconomicsFact(category: .microeconomics, fact: "Signaling theory explains how education may demonstrate ability to employers rather than directly increasing productivity.", learnMoreURL: "https://en.wikipedia.org/wiki/Signalling_(economics)"),

        // Market Failures and Externalities
        EconomicsFact(category: .microeconomics, fact: "Externalities are costs or benefits that affect third parties not involved in a transaction, like pollution.", learnMoreURL: "https://en.wikipedia.org/wiki/Externality"),
        EconomicsFact(category: .microeconomics, fact: "A Pigouvian tax corrects negative externalities by making polluters pay for the social cost of their activities.", learnMoreURL: "https://en.wikipedia.org/wiki/Pigouvian_tax"),
        EconomicsFact(category: .microeconomics, fact: "Public goods are non-excludable and non-rivalrous—national defense and street lighting are classic examples.", learnMoreURL: "https://en.wikipedia.org/wiki/Public_good_(economics)"),
        EconomicsFact(category: .microeconomics, fact: "The free rider problem occurs when people benefit from goods without paying for them, leading to underproduction.", learnMoreURL: "https://en.wikipedia.org/wiki/Free-rider_problem"),
        EconomicsFact(category: .microeconomics, fact: "Asymmetric information exists when one party in a transaction has more information than the other.", learnMoreURL: "https://en.wikipedia.org/wiki/Information_asymmetry"),
        EconomicsFact(category: .microeconomics, fact: "Adverse selection occurs when asymmetric information leads to lower-quality goods or higher-risk individuals dominating markets.", learnMoreURL: "https://en.wikipedia.org/wiki/Adverse_selection"),
        EconomicsFact(category: .microeconomics, fact: "Moral hazard is the tendency to take greater risks when protected from consequences, like being insured.", learnMoreURL: "https://en.wikipedia.org/wiki/Moral_hazard"),
        EconomicsFact(category: .microeconomics, fact: "The Coase theorem suggests that private bargaining can solve externalities if property rights are well-defined and transaction costs are low.", learnMoreURL: "https://en.wikipedia.org/wiki/Coase_theorem"),
        EconomicsFact(category: .microeconomics, fact: "Deadweight loss is the reduction in total surplus that results from market inefficiency, such as taxes or monopoly pricing.", learnMoreURL: "https://en.wikipedia.org/wiki/Deadweight_loss"),
        EconomicsFact(category: .microeconomics, fact: "Common resources are rivalrous but non-excludable—fisheries and forests can be overexploited without proper management.", learnMoreURL: "https://en.wikipedia.org/wiki/Common-pool_resource"),

        // MARK: - Macroeconomics (75 facts)

        // GDP and National Accounts
        EconomicsFact(category: .macroeconomics, fact: "GDP (Gross Domestic Product) measures the total value of all goods and services produced in a country in a year.", learnMoreURL: "https://en.wikipedia.org/wiki/Gross_domestic_product"),
        EconomicsFact(category: .macroeconomics, fact: "GDP can be calculated three ways: expenditure approach (C+I+G+NX), income approach, and production approach.", learnMoreURL: "https://en.wikipedia.org/wiki/Gross_domestic_product"),
        EconomicsFact(category: .macroeconomics, fact: "Real GDP adjusts for inflation, while nominal GDP uses current prices—real GDP better measures actual growth.", learnMoreURL: "https://en.wikipedia.org/wiki/Real_gross_domestic_product"),
        EconomicsFact(category: .macroeconomics, fact: "GDP per capita divides total GDP by population, giving a rough measure of average living standards.", learnMoreURL: "https://en.wikipedia.org/wiki/List_of_countries_by_GDP_(nominal)_per_capita"),
        EconomicsFact(category: .macroeconomics, fact: "GNP (Gross National Product) measures output by a country's citizens, regardless of where production occurs.", learnMoreURL: "https://en.wikipedia.org/wiki/Gross_national_product"),
        EconomicsFact(category: .macroeconomics, fact: "The GDP deflator measures the price level of all domestically produced goods and services.", learnMoreURL: "https://en.wikipedia.org/wiki/GDP_deflator"),
        EconomicsFact(category: .macroeconomics, fact: "Net exports equal exports minus imports—a trade surplus means positive net exports.", learnMoreURL: "https://en.wikipedia.org/wiki/Balance_of_trade"),
        EconomicsFact(category: .macroeconomics, fact: "GDP doesn't capture unpaid work, black markets, or negative externalities like pollution.", learnMoreURL: "https://en.wikipedia.org/wiki/Gross_domestic_product"),
        EconomicsFact(category: .macroeconomics, fact: "Purchasing Power Parity (PPP) adjusts GDP to account for different price levels across countries.", learnMoreURL: "https://en.wikipedia.org/wiki/Purchasing_power_parity"),

        // Inflation
        EconomicsFact(category: .macroeconomics, fact: "Inflation is the rate at which the general price level rises, reducing purchasing power over time.", learnMoreURL: "https://en.wikipedia.org/wiki/Inflation"),
        EconomicsFact(category: .macroeconomics, fact: "The Consumer Price Index (CPI) measures changes in the price of a basket of goods and services.", learnMoreURL: "https://en.wikipedia.org/wiki/Consumer_price_index"),
        EconomicsFact(category: .macroeconomics, fact: "Demand-pull inflation occurs when aggregate demand exceeds supply—too much money chasing too few goods.", learnMoreURL: "https://en.wikipedia.org/wiki/Demand-pull_inflation"),
        EconomicsFact(category: .macroeconomics, fact: "Cost-push inflation occurs when production costs rise, forcing businesses to raise prices.", learnMoreURL: "https://en.wikipedia.org/wiki/Cost-push_inflation"),
        EconomicsFact(category: .macroeconomics, fact: "Core inflation excludes volatile food and energy prices to show underlying inflation trends.", learnMoreURL: "https://en.wikipedia.org/wiki/Core_inflation"),
        EconomicsFact(category: .macroeconomics, fact: "Deflation is a general decrease in prices, which can lead to reduced spending as people wait for lower prices.", learnMoreURL: "https://en.wikipedia.org/wiki/Deflation"),
        EconomicsFact(category: .macroeconomics, fact: "Most central banks target around 2% annual inflation as a balance between price stability and economic flexibility.", learnMoreURL: "https://en.wikipedia.org/wiki/Inflation_targeting"),
        EconomicsFact(category: .macroeconomics, fact: "Hyperinflation occurs when monthly inflation exceeds 50%—prices can double in days or weeks.", learnMoreURL: "https://en.wikipedia.org/wiki/Hyperinflation"),
        EconomicsFact(category: .macroeconomics, fact: "The real interest rate equals the nominal interest rate minus the inflation rate.", learnMoreURL: "https://en.wikipedia.org/wiki/Real_interest_rate"),
        EconomicsFact(category: .macroeconomics, fact: "Inflation expectations can be self-fulfilling—if people expect inflation, they demand higher wages, causing inflation.", learnMoreURL: "https://en.wikipedia.org/wiki/Inflation_expectations"),

        // Unemployment
        EconomicsFact(category: .macroeconomics, fact: "The unemployment rate is the percentage of the labor force that is jobless and actively seeking work.", learnMoreURL: "https://en.wikipedia.org/wiki/Unemployment"),
        EconomicsFact(category: .macroeconomics, fact: "Frictional unemployment is temporary joblessness when transitioning between jobs—it's generally considered healthy.", learnMoreURL: "https://en.wikipedia.org/wiki/Frictional_unemployment"),
        EconomicsFact(category: .macroeconomics, fact: "Structural unemployment occurs when workers' skills don't match available jobs, often due to technological change.", learnMoreURL: "https://en.wikipedia.org/wiki/Structural_unemployment"),
        EconomicsFact(category: .macroeconomics, fact: "Cyclical unemployment rises during recessions as businesses cut workers due to reduced demand.", learnMoreURL: "https://en.wikipedia.org/wiki/Cyclical_unemployment"),
        EconomicsFact(category: .macroeconomics, fact: "The natural rate of unemployment includes frictional and structural unemployment but not cyclical.", learnMoreURL: "https://en.wikipedia.org/wiki/Natural_rate_of_unemployment"),
        EconomicsFact(category: .macroeconomics, fact: "The Phillips Curve suggests an inverse relationship between unemployment and inflation in the short run.", learnMoreURL: "https://en.wikipedia.org/wiki/Phillips_curve"),
        EconomicsFact(category: .macroeconomics, fact: "The labor force participation rate measures the percentage of working-age people who are employed or seeking work.", learnMoreURL: "https://en.wikipedia.org/wiki/Labor_force_participation_rate"),
        EconomicsFact(category: .macroeconomics, fact: "Discouraged workers have stopped looking for jobs and aren't counted in the official unemployment rate.", learnMoreURL: "https://en.wikipedia.org/wiki/Discouraged_worker"),
        EconomicsFact(category: .macroeconomics, fact: "Underemployment includes part-time workers who want full-time work and those overqualified for their jobs.", learnMoreURL: "https://en.wikipedia.org/wiki/Underemployment"),
        EconomicsFact(category: .macroeconomics, fact: "Okun's Law estimates that for every 1% increase in unemployment, GDP falls by about 2%.", learnMoreURL: "https://en.wikipedia.org/wiki/Okun%27s_law"),

        // Monetary Policy
        EconomicsFact(category: .macroeconomics, fact: "Central banks use interest rates to control inflation—higher rates slow borrowing and spending.", learnMoreURL: "https://en.wikipedia.org/wiki/Monetary_policy"),
        EconomicsFact(category: .macroeconomics, fact: "The Federal Reserve is the central bank of the United States, responsible for monetary policy.", learnMoreURL: "https://en.wikipedia.org/wiki/Federal_Reserve"),
        EconomicsFact(category: .macroeconomics, fact: "Open market operations involve central banks buying or selling government bonds to influence money supply.", learnMoreURL: "https://en.wikipedia.org/wiki/Open_market_operation"),
        EconomicsFact(category: .macroeconomics, fact: "The federal funds rate is the interest rate banks charge each other for overnight loans—it influences all other rates.", learnMoreURL: "https://en.wikipedia.org/wiki/Federal_funds_rate"),
        EconomicsFact(category: .macroeconomics, fact: "Quantitative easing involves central banks creating money to buy financial assets when interest rates are already near zero.", learnMoreURL: "https://en.wikipedia.org/wiki/Quantitative_easing"),
        EconomicsFact(category: .macroeconomics, fact: "The reserve requirement is the minimum percentage of deposits banks must hold rather than lend out.", learnMoreURL: "https://en.wikipedia.org/wiki/Reserve_requirement"),
        EconomicsFact(category: .macroeconomics, fact: "The discount rate is the interest rate central banks charge commercial banks for short-term loans.", learnMoreURL: "https://en.wikipedia.org/wiki/Discount_window"),
        EconomicsFact(category: .macroeconomics, fact: "Monetary policy transmission describes how central bank actions affect spending, investment, and prices throughout the economy.", learnMoreURL: "https://en.wikipedia.org/wiki/Monetary_policy"),
        EconomicsFact(category: .macroeconomics, fact: "The Taylor Rule suggests central banks should adjust interest rates based on inflation and output gaps.", learnMoreURL: "https://en.wikipedia.org/wiki/Taylor_rule"),
        EconomicsFact(category: .macroeconomics, fact: "The zero lower bound is the problem that nominal interest rates can't go significantly below zero.", learnMoreURL: "https://en.wikipedia.org/wiki/Zero_lower_bound"),
        EconomicsFact(category: .macroeconomics, fact: "A liquidity trap occurs when monetary policy becomes ineffective because people hoard cash instead of spending.", learnMoreURL: "https://en.wikipedia.org/wiki/Liquidity_trap"),

        // Fiscal Policy
        EconomicsFact(category: .macroeconomics, fact: "Fiscal policy involves government spending and taxation to influence the economy.", learnMoreURL: "https://en.wikipedia.org/wiki/Fiscal_policy"),
        EconomicsFact(category: .macroeconomics, fact: "The multiplier effect shows how an initial spending increase can lead to a larger total increase in economic output.", learnMoreURL: "https://en.wikipedia.org/wiki/Multiplier_(economics)"),
        EconomicsFact(category: .macroeconomics, fact: "Automatic stabilizers are fiscal mechanisms that naturally counteract economic cycles without new legislation.", learnMoreURL: "https://en.wikipedia.org/wiki/Automatic_stabilizer"),
        EconomicsFact(category: .macroeconomics, fact: "Progressive taxes take a larger percentage from higher incomes, helping to redistribute wealth.", learnMoreURL: "https://en.wikipedia.org/wiki/Progressive_tax"),
        EconomicsFact(category: .macroeconomics, fact: "Crowding out occurs when government borrowing raises interest rates, reducing private investment.", learnMoreURL: "https://en.wikipedia.org/wiki/Crowding_out_(economics)"),
        EconomicsFact(category: .macroeconomics, fact: "Ricardian equivalence suggests that government debt and taxes have equivalent effects because people anticipate future taxes.", learnMoreURL: "https://en.wikipedia.org/wiki/Ricardian_equivalence"),
        EconomicsFact(category: .macroeconomics, fact: "The Laffer Curve suggests that beyond a certain point, higher tax rates actually reduce tax revenue.", learnMoreURL: "https://en.wikipedia.org/wiki/Laffer_curve"),
        EconomicsFact(category: .macroeconomics, fact: "A budget deficit occurs when government spending exceeds revenue; a surplus is the opposite.", learnMoreURL: "https://en.wikipedia.org/wiki/Government_budget_balance"),
        EconomicsFact(category: .macroeconomics, fact: "The debt-to-GDP ratio compares a country's public debt to its economic output, indicating debt sustainability.", learnMoreURL: "https://en.wikipedia.org/wiki/Debt-to-GDP_ratio"),

        // Business Cycles
        EconomicsFact(category: .macroeconomics, fact: "A recession is typically defined as two consecutive quarters of negative GDP growth.", learnMoreURL: "https://en.wikipedia.org/wiki/Recession"),
        EconomicsFact(category: .macroeconomics, fact: "Stagflation is a rare combination of stagnant growth, high unemployment, and high inflation.", learnMoreURL: "https://en.wikipedia.org/wiki/Stagflation"),
        EconomicsFact(category: .macroeconomics, fact: "The business cycle consists of expansion, peak, contraction, and trough phases.", learnMoreURL: "https://en.wikipedia.org/wiki/Business_cycle"),
        EconomicsFact(category: .macroeconomics, fact: "Leading economic indicators predict future economic activity—stock prices and building permits are examples.", learnMoreURL: "https://en.wikipedia.org/wiki/Economic_indicator"),
        EconomicsFact(category: .macroeconomics, fact: "Lagging indicators confirm trends after they occur—unemployment rate and corporate profits are examples.", learnMoreURL: "https://en.wikipedia.org/wiki/Economic_indicator"),
        EconomicsFact(category: .macroeconomics, fact: "A depression is a severe and prolonged recession with significant falls in GDP and high unemployment.", learnMoreURL: "https://en.wikipedia.org/wiki/Depression_(economics)"),
        EconomicsFact(category: .macroeconomics, fact: "Output gap measures the difference between actual GDP and potential GDP—negative gaps indicate underperformance.", learnMoreURL: "https://en.wikipedia.org/wiki/Output_gap"),
        EconomicsFact(category: .macroeconomics, fact: "Boom-bust cycles are periods of rapid economic expansion followed by sharp contraction.", learnMoreURL: "https://en.wikipedia.org/wiki/Economic_bubble"),

        // International Trade and Exchange Rates
        EconomicsFact(category: .macroeconomics, fact: "Comparative advantage explains why countries benefit from trading even if one is more productive at everything.", learnMoreURL: "https://en.wikipedia.org/wiki/Comparative_advantage"),
        EconomicsFact(category: .macroeconomics, fact: "A trade deficit means a country imports more than it exports; a trade surplus is the opposite.", learnMoreURL: "https://en.wikipedia.org/wiki/Balance_of_trade"),
        EconomicsFact(category: .macroeconomics, fact: "The current account tracks a country's trade in goods, services, and transfers with the rest of the world.", learnMoreURL: "https://en.wikipedia.org/wiki/Current_account_(balance_of_payments)"),
        EconomicsFact(category: .macroeconomics, fact: "A floating exchange rate is determined by market supply and demand for currencies.", learnMoreURL: "https://en.wikipedia.org/wiki/Floating_exchange_rate"),
        EconomicsFact(category: .macroeconomics, fact: "A fixed exchange rate is maintained by a government at a set value relative to another currency.", learnMoreURL: "https://en.wikipedia.org/wiki/Fixed_exchange_rate_system"),
        EconomicsFact(category: .macroeconomics, fact: "Currency appreciation makes imports cheaper and exports more expensive.", learnMoreURL: "https://en.wikipedia.org/wiki/Currency_appreciation_and_depreciation"),
        EconomicsFact(category: .macroeconomics, fact: "Tariffs are taxes on imported goods, often used to protect domestic industries.", learnMoreURL: "https://en.wikipedia.org/wiki/Tariff"),
        EconomicsFact(category: .macroeconomics, fact: "Quotas limit the quantity of goods that can be imported, raising prices for consumers.", learnMoreURL: "https://en.wikipedia.org/wiki/Import_quota"),
        EconomicsFact(category: .macroeconomics, fact: "The balance of payments records all economic transactions between a country and the rest of the world.", learnMoreURL: "https://en.wikipedia.org/wiki/Balance_of_payments"),
        EconomicsFact(category: .macroeconomics, fact: "Capital flight occurs when investors rapidly move money out of a country due to economic or political instability.", learnMoreURL: "https://en.wikipedia.org/wiki/Capital_flight"),

        // Economic Growth
        EconomicsFact(category: .macroeconomics, fact: "Economic growth is the increase in the production of goods and services over time, typically measured by real GDP.", learnMoreURL: "https://en.wikipedia.org/wiki/Economic_growth"),
        EconomicsFact(category: .macroeconomics, fact: "The Solow model attributes long-run growth to technological progress, not just capital accumulation.", learnMoreURL: "https://en.wikipedia.org/wiki/Solow%E2%80%93Swan_model"),
        EconomicsFact(category: .macroeconomics, fact: "Total factor productivity measures output not explained by traditional inputs—it captures innovation and efficiency.", learnMoreURL: "https://en.wikipedia.org/wiki/Total_factor_productivity"),
        EconomicsFact(category: .macroeconomics, fact: "Catch-up growth occurs when poorer countries grow faster than rich ones by adopting existing technologies.", learnMoreURL: "https://en.wikipedia.org/wiki/Convergence_(economics)"),
        EconomicsFact(category: .macroeconomics, fact: "The rule of 70 estimates doubling time: divide 70 by the growth rate to find years needed to double.", learnMoreURL: "https://en.wikipedia.org/wiki/Rule_of_72"),
        EconomicsFact(category: .macroeconomics, fact: "Sustainable development balances economic growth with environmental protection and social well-being.", learnMoreURL: "https://en.wikipedia.org/wiki/Sustainable_development"),

        // Aggregate Supply and Demand
        EconomicsFact(category: .macroeconomics, fact: "Aggregate demand is the total demand for goods and services in an economy at a given price level.", learnMoreURL: "https://en.wikipedia.org/wiki/Aggregate_demand"),
        EconomicsFact(category: .macroeconomics, fact: "Short-run aggregate supply slopes upward because firms increase output when prices rise above expected levels.", learnMoreURL: "https://en.wikipedia.org/wiki/Aggregate_supply"),
        EconomicsFact(category: .macroeconomics, fact: "Long-run aggregate supply is vertical at potential output, as prices and wages adjust fully over time.", learnMoreURL: "https://en.wikipedia.org/wiki/Aggregate_supply"),
        EconomicsFact(category: .macroeconomics, fact: "Supply shocks suddenly change production costs—oil price spikes are classic negative supply shocks.", learnMoreURL: "https://en.wikipedia.org/wiki/Supply_shock"),
        EconomicsFact(category: .macroeconomics, fact: "Potential GDP is the maximum sustainable output when all resources are fully employed.", learnMoreURL: "https://en.wikipedia.org/wiki/Potential_output"),

        // MARK: - Finance (75 facts)

        // Basic Investing Concepts
        EconomicsFact(category: .finance, fact: "Compound interest is interest earned on both the principal and previously accumulated interest—Einstein allegedly called it the 8th wonder.", learnMoreURL: "https://en.wikipedia.org/wiki/Compound_interest"),
        EconomicsFact(category: .finance, fact: "Diversification reduces risk by spreading investments across different assets that don't move together.", learnMoreURL: "https://en.wikipedia.org/wiki/Diversification_(finance)"),
        EconomicsFact(category: .finance, fact: "The time value of money states that a dollar today is worth more than a dollar tomorrow due to its earning potential.", learnMoreURL: "https://en.wikipedia.org/wiki/Time_value_of_money"),
        EconomicsFact(category: .finance, fact: "The Rule of 72 estimates how long it takes to double your money: divide 72 by your interest rate.", learnMoreURL: "https://en.wikipedia.org/wiki/Rule_of_72"),
        EconomicsFact(category: .finance, fact: "Dollar-cost averaging involves investing fixed amounts regularly, buying more shares when prices are low.", learnMoreURL: "https://en.wikipedia.org/wiki/Dollar_cost_averaging"),
        EconomicsFact(category: .finance, fact: "Asset allocation is how you divide investments among different asset classes like stocks, bonds, and cash.", learnMoreURL: "https://en.wikipedia.org/wiki/Asset_allocation"),
        EconomicsFact(category: .finance, fact: "A bull market is a period of rising prices and investor optimism; a bear market is the opposite.", learnMoreURL: "https://en.wikipedia.org/wiki/Bull_market"),
        EconomicsFact(category: .finance, fact: "An index fund tracks a market index like the S&P 500, offering broad diversification at low cost.", learnMoreURL: "https://en.wikipedia.org/wiki/Index_fund"),
        EconomicsFact(category: .finance, fact: "Rebalancing means periodically adjusting your portfolio back to your target asset allocation.", learnMoreURL: "https://en.wikipedia.org/wiki/Rebalancing_investments"),

        // Stocks and Bonds
        EconomicsFact(category: .finance, fact: "A bond is essentially a loan to a government or company that pays you interest over time.", learnMoreURL: "https://en.wikipedia.org/wiki/Bond_(finance)"),
        EconomicsFact(category: .finance, fact: "The stock market historically returns about 7-10% annually on average, but with significant year-to-year volatility.", learnMoreURL: "https://en.wikipedia.org/wiki/Stock_market"),
        EconomicsFact(category: .finance, fact: "Stocks represent ownership in a company; bondholders are creditors who get paid before stockholders.", learnMoreURL: "https://en.wikipedia.org/wiki/Stock"),
        EconomicsFact(category: .finance, fact: "Bond prices and interest rates move inversely—when rates rise, existing bond prices fall.", learnMoreURL: "https://en.wikipedia.org/wiki/Bond_valuation"),
        EconomicsFact(category: .finance, fact: "Dividends are portions of company profits distributed to shareholders, typically quarterly.", learnMoreURL: "https://en.wikipedia.org/wiki/Dividend"),
        EconomicsFact(category: .finance, fact: "The P/E ratio (price-to-earnings) compares a stock's price to its earnings per share—higher ratios may indicate overvaluation.", learnMoreURL: "https://en.wikipedia.org/wiki/Price%E2%80%93earnings_ratio"),
        EconomicsFact(category: .finance, fact: "Market capitalization is a company's total stock value—share price multiplied by shares outstanding.", learnMoreURL: "https://en.wikipedia.org/wiki/Market_capitalization"),
        EconomicsFact(category: .finance, fact: "Treasury bonds are considered risk-free because they're backed by the US government's ability to tax.", learnMoreURL: "https://en.wikipedia.org/wiki/United_States_Treasury_security"),
        EconomicsFact(category: .finance, fact: "Yield to maturity is the total return expected if a bond is held until it matures.", learnMoreURL: "https://en.wikipedia.org/wiki/Yield_to_maturity"),
        EconomicsFact(category: .finance, fact: "Blue-chip stocks are shares in large, well-established companies with a history of stable earnings.", learnMoreURL: "https://en.wikipedia.org/wiki/Blue_chip_(stock_market)"),
        EconomicsFact(category: .finance, fact: "An IPO (Initial Public Offering) is when a private company first sells shares to the public.", learnMoreURL: "https://en.wikipedia.org/wiki/Initial_public_offering"),
        EconomicsFact(category: .finance, fact: "Bond duration measures sensitivity to interest rate changes—longer duration means more price volatility.", learnMoreURL: "https://en.wikipedia.org/wiki/Bond_duration"),

        // Risk and Return
        EconomicsFact(category: .finance, fact: "Liquidity refers to how quickly an asset can be converted to cash without losing value.", learnMoreURL: "https://en.wikipedia.org/wiki/Market_liquidity"),
        EconomicsFact(category: .finance, fact: "Risk and return are generally correlated—higher potential returns usually come with higher risk.", learnMoreURL: "https://en.wikipedia.org/wiki/Risk%E2%80%93return_spectrum"),
        EconomicsFact(category: .finance, fact: "Standard deviation measures investment volatility—higher standard deviation means more price swings.", learnMoreURL: "https://en.wikipedia.org/wiki/Standard_deviation"),
        EconomicsFact(category: .finance, fact: "Beta measures a stock's volatility relative to the market—a beta above 1 means more volatile than the market.", learnMoreURL: "https://en.wikipedia.org/wiki/Beta_(finance)"),
        EconomicsFact(category: .finance, fact: "The Sharpe ratio measures risk-adjusted returns—higher ratios indicate better return per unit of risk.", learnMoreURL: "https://en.wikipedia.org/wiki/Sharpe_ratio"),
        EconomicsFact(category: .finance, fact: "Systematic risk affects the entire market and cannot be diversified away; unsystematic risk is company-specific.", learnMoreURL: "https://en.wikipedia.org/wiki/Systematic_risk"),
        EconomicsFact(category: .finance, fact: "Value at Risk (VaR) estimates the maximum potential loss over a given time period with a certain confidence level.", learnMoreURL: "https://en.wikipedia.org/wiki/Value_at_risk"),
        EconomicsFact(category: .finance, fact: "Correlation measures how two assets move together—negative correlation means they move in opposite directions.", learnMoreURL: "https://en.wikipedia.org/wiki/Correlation"),

        // Portfolio Theory
        EconomicsFact(category: .finance, fact: "Modern Portfolio Theory shows how investors can maximize returns for a given risk level through diversification.", learnMoreURL: "https://en.wikipedia.org/wiki/Modern_portfolio_theory"),
        EconomicsFact(category: .finance, fact: "The efficient frontier represents portfolios offering the highest expected return for each level of risk.", learnMoreURL: "https://en.wikipedia.org/wiki/Efficient_frontier"),
        EconomicsFact(category: .finance, fact: "CAPM (Capital Asset Pricing Model) relates expected returns to systematic risk measured by beta.", learnMoreURL: "https://en.wikipedia.org/wiki/Capital_asset_pricing_model"),
        EconomicsFact(category: .finance, fact: "Alpha measures investment performance relative to a benchmark—positive alpha means outperformance.", learnMoreURL: "https://en.wikipedia.org/wiki/Alpha_(finance)"),
        EconomicsFact(category: .finance, fact: "The risk-free rate is the return on an investment with zero risk, typically approximated by Treasury bill yields.", learnMoreURL: "https://en.wikipedia.org/wiki/Risk-free_interest_rate"),
        EconomicsFact(category: .finance, fact: "A 60/40 portfolio (60% stocks, 40% bonds) has been a traditional balanced investment approach.", learnMoreURL: "https://en.wikipedia.org/wiki/Asset_allocation"),

        // Derivatives
        EconomicsFact(category: .finance, fact: "Options give the holder the right, but not obligation, to buy or sell an asset at a set price.", learnMoreURL: "https://en.wikipedia.org/wiki/Option_(finance)"),
        EconomicsFact(category: .finance, fact: "A call option gives the right to buy; a put option gives the right to sell.", learnMoreURL: "https://en.wikipedia.org/wiki/Call_option"),
        EconomicsFact(category: .finance, fact: "Futures contracts obligate parties to buy or sell an asset at a predetermined price on a future date.", learnMoreURL: "https://en.wikipedia.org/wiki/Futures_contract"),
        EconomicsFact(category: .finance, fact: "The Black-Scholes model revolutionized options pricing by providing a formula to value options.", learnMoreURL: "https://en.wikipedia.org/wiki/Black%E2%80%93Scholes_model"),
        EconomicsFact(category: .finance, fact: "Hedging uses derivatives to reduce risk—farmers use futures to lock in crop prices.", learnMoreURL: "https://en.wikipedia.org/wiki/Hedge_(finance)"),
        EconomicsFact(category: .finance, fact: "Swaps are agreements to exchange cash flows—interest rate swaps are the most common type.", learnMoreURL: "https://en.wikipedia.org/wiki/Swap_(finance)"),
        EconomicsFact(category: .finance, fact: "Credit default swaps are essentially insurance against bond defaults—they played a key role in the 2008 crisis.", learnMoreURL: "https://en.wikipedia.org/wiki/Credit_default_swap"),
        EconomicsFact(category: .finance, fact: "Leverage amplifies both gains and losses—margin trading lets investors borrow to increase position size.", learnMoreURL: "https://en.wikipedia.org/wiki/Leverage_(finance)"),

        // Banking and Credit
        EconomicsFact(category: .finance, fact: "Fractional reserve banking allows banks to lend out most deposits, keeping only a fraction as reserves.", learnMoreURL: "https://en.wikipedia.org/wiki/Fractional-reserve_banking"),
        EconomicsFact(category: .finance, fact: "The money multiplier shows how initial deposits can create more money through repeated lending.", learnMoreURL: "https://en.wikipedia.org/wiki/Money_multiplier"),
        EconomicsFact(category: .finance, fact: "FDIC insurance protects bank deposits up to $250,000 per depositor, per bank.", learnMoreURL: "https://en.wikipedia.org/wiki/Federal_Deposit_Insurance_Corporation"),
        EconomicsFact(category: .finance, fact: "A credit score summarizes your credit history—FICO scores range from 300 to 850.", learnMoreURL: "https://en.wikipedia.org/wiki/Credit_score"),
        EconomicsFact(category: .finance, fact: "APR (Annual Percentage Rate) includes interest and fees, giving a more complete cost of borrowing.", learnMoreURL: "https://en.wikipedia.org/wiki/Annual_percentage_rate"),
        EconomicsFact(category: .finance, fact: "A bank run occurs when many depositors withdraw simultaneously, fearing the bank will fail.", learnMoreURL: "https://en.wikipedia.org/wiki/Bank_run"),
        EconomicsFact(category: .finance, fact: "The prime rate is the interest rate banks charge their most creditworthy customers.", learnMoreURL: "https://en.wikipedia.org/wiki/Prime_rate"),
        EconomicsFact(category: .finance, fact: "Collateral is an asset pledged to secure a loan—your house is collateral for your mortgage.", learnMoreURL: "https://en.wikipedia.org/wiki/Collateral_(finance)"),

        // Corporate Finance
        EconomicsFact(category: .finance, fact: "Net present value (NPV) calculates the current worth of future cash flows minus the initial investment.", learnMoreURL: "https://en.wikipedia.org/wiki/Net_present_value"),
        EconomicsFact(category: .finance, fact: "Internal rate of return (IRR) is the discount rate that makes an investment's NPV equal to zero.", learnMoreURL: "https://en.wikipedia.org/wiki/Internal_rate_of_return"),
        EconomicsFact(category: .finance, fact: "WACC (Weighted Average Cost of Capital) is the average rate a company pays to finance its assets.", learnMoreURL: "https://en.wikipedia.org/wiki/Weighted_average_cost_of_capital"),
        EconomicsFact(category: .finance, fact: "Free cash flow is cash available after a company pays for operations and capital expenditures.", learnMoreURL: "https://en.wikipedia.org/wiki/Free_cash_flow"),
        EconomicsFact(category: .finance, fact: "A leveraged buyout (LBO) uses significant debt to acquire a company, using the target's assets as collateral.", learnMoreURL: "https://en.wikipedia.org/wiki/Leveraged_buyout"),
        EconomicsFact(category: .finance, fact: "Capital structure refers to the mix of debt and equity a company uses to finance its operations.", learnMoreURL: "https://en.wikipedia.org/wiki/Capital_structure"),
        EconomicsFact(category: .finance, fact: "The Modigliani-Miller theorem states that in a perfect market, capital structure doesn't affect firm value.", learnMoreURL: "https://en.wikipedia.org/wiki/Modigliani%E2%80%93Miller_theorem"),
        EconomicsFact(category: .finance, fact: "A stock buyback is when a company repurchases its own shares, reducing shares outstanding.", learnMoreURL: "https://en.wikipedia.org/wiki/Share_repurchase"),

        // Personal Finance
        EconomicsFact(category: .finance, fact: "The 50/30/20 rule suggests spending 50% of income on needs, 30% on wants, and 20% on savings.", learnMoreURL: "https://en.wikipedia.org/wiki/Personal_finance"),
        EconomicsFact(category: .finance, fact: "An emergency fund should cover 3-6 months of expenses to protect against unexpected financial shocks.", learnMoreURL: "https://en.wikipedia.org/wiki/Emergency_fund"),
        EconomicsFact(category: .finance, fact: "A 401(k) is a tax-advantaged retirement account often with employer matching contributions.", learnMoreURL: "https://en.wikipedia.org/wiki/401(k)"),
        EconomicsFact(category: .finance, fact: "Roth accounts are funded with after-tax dollars, but withdrawals in retirement are tax-free.", learnMoreURL: "https://en.wikipedia.org/wiki/Roth_IRA"),
        EconomicsFact(category: .finance, fact: "Net worth is total assets minus total liabilities—the single best measure of personal financial health.", learnMoreURL: "https://en.wikipedia.org/wiki/Net_worth"),
        EconomicsFact(category: .finance, fact: "The debt avalanche method pays off highest-interest debt first, minimizing total interest paid.", learnMoreURL: "https://en.wikipedia.org/wiki/Debt_avalanche"),
        EconomicsFact(category: .finance, fact: "Term life insurance provides coverage for a specific period and is typically much cheaper than whole life.", learnMoreURL: "https://en.wikipedia.org/wiki/Term_life_insurance"),
        EconomicsFact(category: .finance, fact: "A mortgage amortization schedule shows how each payment splits between principal and interest over time.", learnMoreURL: "https://en.wikipedia.org/wiki/Amortization_schedule"),

        // Markets and Trading
        EconomicsFact(category: .finance, fact: "The efficient market hypothesis suggests stock prices reflect all available information.", learnMoreURL: "https://en.wikipedia.org/wiki/Efficient-market_hypothesis"),
        EconomicsFact(category: .finance, fact: "Arbitrage exploits price differences in different markets to make risk-free profit.", learnMoreURL: "https://en.wikipedia.org/wiki/Arbitrage"),
        EconomicsFact(category: .finance, fact: "A market maker provides liquidity by continuously offering to buy and sell securities.", learnMoreURL: "https://en.wikipedia.org/wiki/Market_maker"),
        EconomicsFact(category: .finance, fact: "Short selling involves borrowing shares to sell, hoping to buy them back cheaper later.", learnMoreURL: "https://en.wikipedia.org/wiki/Short_(finance)"),
        EconomicsFact(category: .finance, fact: "The bid-ask spread is the difference between the highest price a buyer will pay and the lowest a seller will accept.", learnMoreURL: "https://en.wikipedia.org/wiki/Bid%E2%80%93ask_spread"),
        EconomicsFact(category: .finance, fact: "High-frequency trading uses algorithms to execute thousands of trades per second.", learnMoreURL: "https://en.wikipedia.org/wiki/High-frequency_trading"),
        EconomicsFact(category: .finance, fact: "Circuit breakers temporarily halt trading when markets drop sharply to prevent panic selling.", learnMoreURL: "https://en.wikipedia.org/wiki/Trading_curb"),

        // Behavioral Finance
        EconomicsFact(category: .finance, fact: "Herd behavior in finance leads investors to follow the crowd rather than their own analysis.", learnMoreURL: "https://en.wikipedia.org/wiki/Herd_behavior"),
        EconomicsFact(category: .finance, fact: "Confirmation bias causes investors to seek information that supports their existing beliefs.", learnMoreURL: "https://en.wikipedia.org/wiki/Confirmation_bias"),
        EconomicsFact(category: .finance, fact: "Overconfidence bias leads investors to overestimate their ability to pick winning investments.", learnMoreURL: "https://en.wikipedia.org/wiki/Overconfidence_effect"),
        EconomicsFact(category: .finance, fact: "Recency bias causes investors to weight recent events too heavily when making decisions.", learnMoreURL: "https://en.wikipedia.org/wiki/Recency_bias"),
        EconomicsFact(category: .finance, fact: "Disposition effect makes investors sell winning investments too early and hold losing ones too long.", learnMoreURL: "https://en.wikipedia.org/wiki/Disposition_effect"),

        // MARK: - History (75 facts)

        // Major Economists
        EconomicsFact(category: .history, fact: "Adam Smith's 'The Wealth of Nations' (1776) laid the foundation for modern economics and free market theory.", learnMoreURL: "https://en.wikipedia.org/wiki/The_Wealth_of_Nations"),
        EconomicsFact(category: .history, fact: "John Maynard Keynes revolutionized economics in the 1930s by arguing governments should spend during recessions.", learnMoreURL: "https://en.wikipedia.org/wiki/John_Maynard_Keynes"),
        EconomicsFact(category: .history, fact: "Milton Friedman championed monetarism and free markets, arguing inflation is always a monetary phenomenon.", learnMoreURL: "https://en.wikipedia.org/wiki/Milton_Friedman"),
        EconomicsFact(category: .history, fact: "Karl Marx's 'Das Kapital' (1867) critiqued capitalism and influenced socialist and communist movements worldwide.", learnMoreURL: "https://en.wikipedia.org/wiki/Das_Kapital"),
        EconomicsFact(category: .history, fact: "David Ricardo developed the theory of comparative advantage in 1817, still central to international trade theory.", learnMoreURL: "https://en.wikipedia.org/wiki/David_Ricardo"),
        EconomicsFact(category: .history, fact: "Friedrich Hayek won the Nobel Prize in 1974 for his work on money theory and economic fluctuations.", learnMoreURL: "https://en.wikipedia.org/wiki/Friedrich_Hayek"),
        EconomicsFact(category: .history, fact: "John Nash won the Nobel Prize in 1994 for his work on game theory and the Nash equilibrium.", learnMoreURL: "https://en.wikipedia.org/wiki/John_Forbes_Nash_Jr."),
        EconomicsFact(category: .history, fact: "Paul Samuelson wrote the best-selling economics textbook ever and won the Nobel Prize in 1970.", learnMoreURL: "https://en.wikipedia.org/wiki/Paul_Samuelson"),
        EconomicsFact(category: .history, fact: "Alfred Marshall's 'Principles of Economics' (1890) introduced supply and demand curves as we know them today.", learnMoreURL: "https://en.wikipedia.org/wiki/Alfred_Marshall"),
        EconomicsFact(category: .history, fact: "Joseph Schumpeter popularized the term 'creative destruction' to describe capitalism's constant reinvention.", learnMoreURL: "https://en.wikipedia.org/wiki/Joseph_Schumpeter"),
        EconomicsFact(category: .history, fact: "Irving Fisher was one of America's greatest economists but lost his reputation predicting stocks would rise just before 1929 crash.", learnMoreURL: "https://en.wikipedia.org/wiki/Irving_Fisher"),
        EconomicsFact(category: .history, fact: "Thomas Malthus predicted population would outstrip food supply—a fear that hasn't materialized due to technology.", learnMoreURL: "https://en.wikipedia.org/wiki/Thomas_Robert_Malthus"),
        EconomicsFact(category: .history, fact: "Daniel Kahneman won the Nobel Prize in Economics in 2002 for integrating psychology into economic analysis.", learnMoreURL: "https://en.wikipedia.org/wiki/Daniel_Kahneman"),

        // Economic Crises
        EconomicsFact(category: .history, fact: "The Great Depression (1929-1939) saw unemployment reach 25% in the US and led to major economic policy reforms.", learnMoreURL: "https://en.wikipedia.org/wiki/Great_Depression"),
        EconomicsFact(category: .history, fact: "Hyperinflation in Weimar Germany (1923) saw prices double every few days—a loaf of bread cost billions of marks.", learnMoreURL: "https://en.wikipedia.org/wiki/Hyperinflation_in_the_Weimar_Republic"),
        EconomicsFact(category: .history, fact: "The 2008 financial crisis was triggered by subprime mortgages and led to the worst recession since the 1930s.", learnMoreURL: "https://en.wikipedia.org/wiki/Financial_crisis_of_2007%E2%80%932008"),
        EconomicsFact(category: .history, fact: "The Asian Financial Crisis of 1997 started in Thailand and spread across East Asia, requiring IMF bailouts.", learnMoreURL: "https://en.wikipedia.org/wiki/1997_Asian_financial_crisis"),
        EconomicsFact(category: .history, fact: "The 1970s oil crisis quadrupled oil prices and caused stagflation in Western economies.", learnMoreURL: "https://en.wikipedia.org/wiki/1973_oil_crisis"),
        EconomicsFact(category: .history, fact: "The dot-com bubble burst in 2000-2002, with the NASDAQ losing nearly 80% of its value.", learnMoreURL: "https://en.wikipedia.org/wiki/Dot-com_bubble"),
        EconomicsFact(category: .history, fact: "Argentina defaulted on $95 billion in debt in 2001—the largest sovereign default in history at the time.", learnMoreURL: "https://en.wikipedia.org/wiki/1998%E2%80%932002_Argentine_great_depression"),
        EconomicsFact(category: .history, fact: "Japan's 'Lost Decade' began in 1991 when an asset bubble burst, leading to decades of stagnation.", learnMoreURL: "https://en.wikipedia.org/wiki/Lost_Decades"),
        EconomicsFact(category: .history, fact: "The Long-Term Capital Management collapse in 1998 nearly caused a global financial crisis.", learnMoreURL: "https://en.wikipedia.org/wiki/Long-Term_Capital_Management"),
        EconomicsFact(category: .history, fact: "The Panic of 1907 led to bank runs and ultimately the creation of the Federal Reserve in 1913.", learnMoreURL: "https://en.wikipedia.org/wiki/Panic_of_1907"),
        EconomicsFact(category: .history, fact: "Zimbabwe experienced hyperinflation of 89.7 sextillion percent in 2008—prices doubled every 24 hours.", learnMoreURL: "https://en.wikipedia.org/wiki/Hyperinflation_in_Zimbabwe"),
        EconomicsFact(category: .history, fact: "The European debt crisis (2010-2012) threatened the eurozone as Greece, Ireland, and Portugal needed bailouts.", learnMoreURL: "https://en.wikipedia.org/wiki/European_debt_crisis"),

        // Market Crashes and Bubbles
        EconomicsFact(category: .history, fact: "The Dutch Tulip Mania (1637) is considered the first recorded speculative bubble in history.", learnMoreURL: "https://en.wikipedia.org/wiki/Tulip_mania"),
        EconomicsFact(category: .history, fact: "Black Monday (October 19, 1987) saw the Dow Jones fall 22.6% in a single day—the largest one-day percentage drop.", learnMoreURL: "https://en.wikipedia.org/wiki/Black_Monday_(1987)"),
        EconomicsFact(category: .history, fact: "The Wall Street Crash of 1929 triggered the Great Depression, with the Dow losing 89% of its value by 1932.", learnMoreURL: "https://en.wikipedia.org/wiki/Wall_Street_Crash_of_1929"),
        EconomicsFact(category: .history, fact: "The South Sea Bubble of 1720 ruined thousands of British investors, including Isaac Newton.", learnMoreURL: "https://en.wikipedia.org/wiki/South_Sea_Company"),
        EconomicsFact(category: .history, fact: "The Mississippi Bubble (1719-1720) was a French financial scheme that caused economic chaos when it collapsed.", learnMoreURL: "https://en.wikipedia.org/wiki/Mississippi_Company"),
        EconomicsFact(category: .history, fact: "The Flash Crash of May 6, 2010 saw the Dow drop nearly 1,000 points in minutes before recovering.", learnMoreURL: "https://en.wikipedia.org/wiki/2010_flash_crash"),
        EconomicsFact(category: .history, fact: "The Japanese asset bubble peaked in 1989 with the Nikkei at 38,916—a level not seen again for over 30 years.", learnMoreURL: "https://en.wikipedia.org/wiki/Japanese_asset_price_bubble"),
        EconomicsFact(category: .history, fact: "The Railway Mania of the 1840s was a speculative bubble in British railroad stocks that collapsed in 1847.", learnMoreURL: "https://en.wikipedia.org/wiki/Railway_mania"),

        // Currency and Banking History
        EconomicsFact(category: .history, fact: "The Bretton Woods Agreement (1944) established the US dollar as the world's reserve currency.", learnMoreURL: "https://en.wikipedia.org/wiki/Bretton_Woods_system"),
        EconomicsFact(category: .history, fact: "The gold standard linked currency values to gold—most countries abandoned it during the Great Depression.", learnMoreURL: "https://en.wikipedia.org/wiki/Gold_standard"),
        EconomicsFact(category: .history, fact: "President Nixon ended dollar-to-gold convertibility in 1971, creating the modern floating exchange rate system.", learnMoreURL: "https://en.wikipedia.org/wiki/Nixon_shock"),
        EconomicsFact(category: .history, fact: "The Bank of England, founded in 1694, is the second-oldest central bank still in operation.", learnMoreURL: "https://en.wikipedia.org/wiki/Bank_of_England"),
        EconomicsFact(category: .history, fact: "The Federal Reserve was created in 1913 after a series of banking panics demonstrated the need for a central bank.", learnMoreURL: "https://en.wikipedia.org/wiki/Federal_Reserve"),
        EconomicsFact(category: .history, fact: "The euro was introduced in 1999 and is now used by 20 European Union countries.", learnMoreURL: "https://en.wikipedia.org/wiki/Euro"),
        EconomicsFact(category: .history, fact: "China invented paper money around 1000 CE during the Song Dynasty—centuries before Europe.", learnMoreURL: "https://en.wikipedia.org/wiki/Banknote"),
        EconomicsFact(category: .history, fact: "The Medici Bank (1397-1494) was the largest and most respected European bank for nearly a century.", learnMoreURL: "https://en.wikipedia.org/wiki/Medici_Bank"),
        EconomicsFact(category: .history, fact: "The Swedish Riksbank, founded in 1668, is the world's oldest central bank still operating.", learnMoreURL: "https://en.wikipedia.org/wiki/Sveriges_Riksbank"),
        EconomicsFact(category: .history, fact: "Bitcoin, the first cryptocurrency, was created in 2009 by the pseudonymous Satoshi Nakamoto.", learnMoreURL: "https://en.wikipedia.org/wiki/Bitcoin"),

        // Trade History
        EconomicsFact(category: .history, fact: "The Silk Road connected China to the Mediterranean for over 1,500 years, enabling trade in silk, spices, and ideas.", learnMoreURL: "https://en.wikipedia.org/wiki/Silk_Road"),
        EconomicsFact(category: .history, fact: "The Dutch East India Company (1602) was the first publicly traded company and the first multinational corporation.", learnMoreURL: "https://en.wikipedia.org/wiki/Dutch_East_India_Company"),
        EconomicsFact(category: .history, fact: "NAFTA (1994) created a free trade zone between the US, Canada, and Mexico—one of the world's largest.", learnMoreURL: "https://en.wikipedia.org/wiki/North_American_Free_Trade_Agreement"),
        EconomicsFact(category: .history, fact: "The World Trade Organization was established in 1995 to regulate and facilitate international trade.", learnMoreURL: "https://en.wikipedia.org/wiki/World_Trade_Organization"),
        EconomicsFact(category: .history, fact: "The Smoot-Hawley Tariff (1930) raised US tariffs and is blamed for deepening the Great Depression.", learnMoreURL: "https://en.wikipedia.org/wiki/Smoot%E2%80%93Hawley_Tariff_Act"),
        EconomicsFact(category: .history, fact: "The British Corn Laws (1815-1846) protected agricultural interests until repealed, symbolizing free trade's triumph.", learnMoreURL: "https://en.wikipedia.org/wiki/Corn_Laws"),
        EconomicsFact(category: .history, fact: "The Hanseatic League was a medieval commercial confederation that dominated Northern European trade.", learnMoreURL: "https://en.wikipedia.org/wiki/Hanseatic_League"),
        EconomicsFact(category: .history, fact: "The tea trade was so valuable that it led to the Opium Wars between Britain and China (1839-1860).", learnMoreURL: "https://en.wikipedia.org/wiki/Opium_Wars"),

        // Industrial and Economic Development
        EconomicsFact(category: .history, fact: "The Industrial Revolution began in Britain around 1760, transforming agricultural economies into manufacturing ones.", learnMoreURL: "https://en.wikipedia.org/wiki/Industrial_Revolution"),
        EconomicsFact(category: .history, fact: "The Marshall Plan (1948-1952) provided $13 billion to rebuild Western Europe after World War II.", learnMoreURL: "https://en.wikipedia.org/wiki/Marshall_Plan"),
        EconomicsFact(category: .history, fact: "China's economic reforms starting in 1978 lifted over 800 million people out of poverty.", learnMoreURL: "https://en.wikipedia.org/wiki/Chinese_economic_reform"),
        EconomicsFact(category: .history, fact: "The New Deal (1933-1939) was FDR's program to combat the Great Depression through government intervention.", learnMoreURL: "https://en.wikipedia.org/wiki/New_Deal"),
        EconomicsFact(category: .history, fact: "Japan's post-WWII economic miracle saw it grow from ruins to the world's second-largest economy by 1968.", learnMoreURL: "https://en.wikipedia.org/wiki/Japanese_economic_miracle"),
        EconomicsFact(category: .history, fact: "The Asian Tigers (Hong Kong, Singapore, South Korea, Taiwan) achieved rapid industrialization from the 1960s-1990s.", learnMoreURL: "https://en.wikipedia.org/wiki/Four_Asian_Tigers"),
        EconomicsFact(category: .history, fact: "The Glass-Steagall Act (1933) separated commercial and investment banking—its 1999 repeal is debated as a crisis cause.", learnMoreURL: "https://en.wikipedia.org/wiki/Glass%E2%80%93Steagall_legislation"),
        EconomicsFact(category: .history, fact: "The IMF and World Bank were created at Bretton Woods in 1944 to promote global economic stability.", learnMoreURL: "https://en.wikipedia.org/wiki/Bretton_Woods_system"),
        EconomicsFact(category: .history, fact: "India's economic liberalization in 1991 ended the 'License Raj' and accelerated growth dramatically.", learnMoreURL: "https://en.wikipedia.org/wiki/Economic_liberalisation_in_India"),

        // Economic Policy Milestones
        EconomicsFact(category: .history, fact: "Social Security was created in 1935 as part of the New Deal to provide retirement income for Americans.", learnMoreURL: "https://en.wikipedia.org/wiki/Social_Security_(United_States)"),
        EconomicsFact(category: .history, fact: "The Volcker Shock (1979-1981) raised US interest rates to 20% to break inflation, causing a sharp recession.", learnMoreURL: "https://en.wikipedia.org/wiki/Paul_Volcker"),
        EconomicsFact(category: .history, fact: "Reagan's tax cuts in 1981 reduced the top marginal rate from 70% to 28% by 1988.", learnMoreURL: "https://en.wikipedia.org/wiki/Economic_Recovery_Tax_Act_of_1981"),
        EconomicsFact(category: .history, fact: "The UK's Big Bang (1986) deregulated financial markets, transforming London into a global financial center.", learnMoreURL: "https://en.wikipedia.org/wiki/Big_Bang_(financial_markets)"),
        EconomicsFact(category: .history, fact: "Germany's post-WWII 'economic miracle' combined free markets with strong social welfare—the social market economy.", learnMoreURL: "https://en.wikipedia.org/wiki/Wirtschaftswunder"),
        EconomicsFact(category: .history, fact: "TARP (2008) authorized $700 billion to rescue the US financial system during the crisis.", learnMoreURL: "https://en.wikipedia.org/wiki/Troubled_Asset_Relief_Program"),
        EconomicsFact(category: .history, fact: "The Dodd-Frank Act (2010) was the most significant financial regulation since the Great Depression.", learnMoreURL: "https://en.wikipedia.org/wiki/Dodd%E2%80%93Frank_Wall_Street_Reform_and_Consumer_Protection_Act"),
        EconomicsFact(category: .history, fact: "Sweden's 1990s banking crisis response became a model for handling financial crises—nationalizing then privatizing banks.", learnMoreURL: "https://en.wikipedia.org/wiki/Swedish_banking_rescue"),
        EconomicsFact(category: .history, fact: "The Plaza Accord (1985) coordinated currency intervention by major economies to depreciate the US dollar.", learnMoreURL: "https://en.wikipedia.org/wiki/Plaza_Accord"),
        EconomicsFact(category: .history, fact: "Chile's pension privatization in 1981 created individual retirement accounts—a model studied worldwide.", learnMoreURL: "https://en.wikipedia.org/wiki/Pensions_in_Chile"),
        EconomicsFact(category: .history, fact: "The UK privatizations under Thatcher (1980s) sold state-owned industries like British Telecom and British Gas.", learnMoreURL: "https://en.wikipedia.org/wiki/Privatisation_in_the_United_Kingdom"),
        EconomicsFact(category: .history, fact: "Shock therapy in post-Soviet Russia (1992) rapidly liberalized prices, leading to hyperinflation and social upheaval.", learnMoreURL: "https://en.wikipedia.org/wiki/Shock_therapy_(economics)"),

        // Nobel Prizes and Academic Milestones
        EconomicsFact(category: .history, fact: "The Nobel Prize in Economics was first awarded in 1969 to Ragnar Frisch and Jan Tinbergen.", learnMoreURL: "https://en.wikipedia.org/wiki/Nobel_Memorial_Prize_in_Economic_Sciences"),
        EconomicsFact(category: .history, fact: "Elinor Ostrom became the first woman to win the Nobel Prize in Economics in 2009 for her work on common resources.", learnMoreURL: "https://en.wikipedia.org/wiki/Elinor_Ostrom"),
        EconomicsFact(category: .history, fact: "The efficient market hypothesis was developed by Eugene Fama in the 1960s, earning him a Nobel Prize in 2013.", learnMoreURL: "https://en.wikipedia.org/wiki/Eugene_Fama"),
        EconomicsFact(category: .history, fact: "Gary Becker applied economic analysis to crime, discrimination, and family, winning the Nobel Prize in 1992.", learnMoreURL: "https://en.wikipedia.org/wiki/Gary_Becker"),
        EconomicsFact(category: .history, fact: "Robert Shiller predicted both the dot-com and housing bubbles, winning the Nobel Prize in 2013.", learnMoreURL: "https://en.wikipedia.org/wiki/Robert_J._Shiller"),
    ]

    static func randomFact() -> EconomicsFact {
        facts.randomElement()!
    }

    static func dailyFact() -> EconomicsFact {
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        let index = (dayOfYear - 1) % facts.count
        return facts[index]
    }
}
