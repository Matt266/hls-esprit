# 2025-07-08T11:30:22.258112500
import vitis

client = vitis.create_client()
client.set_workspace(path="hls-esprit")

comp = client.get_component(name="esprit")
comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION")

vitis.dispose()

