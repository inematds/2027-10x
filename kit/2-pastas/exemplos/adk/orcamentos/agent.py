# Agente do Google ADK (precisa de Python, do pacote google-adk e de uma chave em .env).
from google.adk.agents.llm_agent import Agent

root_agent = Agent(
    model="gemini-flash-latest",
    name="orcamentos",
    description="Monta orçamentos de pintura.",
    instruction="Monte o orçamento só com os preços informados. Se faltar preço, pergunte.",
)
