TODAY := $(shell date +"%Y-%m-%d-%A")
IMAGE_NAME = artillery-test:latest
DOCKER_APP_PATH = /app

build:
	docker build --no-cache -t $(IMAGE_NAME) -f ./artillery/Dockerfile ./artillery


TEST_STAGE = dev
TEST_ENV-SVL = svl
test-ui-portfolio-tests--dev-svl: 
	docker run --rm -it \
		-v ${PWD}/.env.$(TEST_ENV-SVL):$(DOCKER_APP_PATH)/.env.$(TEST_ENV-SVL) \
  		-v ${PWD}/artillery:$(DOCKER_APP_PATH)/artillery \
 		-v ${PWD}/out:$(DOCKER_APP_PATH)/out \
  		$(IMAGE_NAME) \
  		run --env-file=$(DOCKER_APP_PATH)/.env.$(TEST_ENV-SVL) \
			--environment $(TEST_STAGE) \
			--output $(DOCKER_APP_PATH)/out/report-$(TODAY)-$(TEST_ENV-SVL).json \
			$(DOCKER_APP_PATH)/artillery/.artillery/ui-portfolio-tests/config.yml

TEST_ENV-NXT = nxt
test-ui-portfolio-tests--dev-nxt: 
	docker run --rm -it \
		-v ${PWD}/.env.$(TEST_ENV-NXT):$(DOCKER_APP_PATH)/.env.$(TEST_ENV-NXT) \
  		-v ${PWD}/artillery:$(DOCKER_APP_PATH)/artillery \
 		-v ${PWD}/out:$(DOCKER_APP_PATH)/out \
  		$(IMAGE_NAME) \
  		run --env-file=$(DOCKER_APP_PATH)/.env.$(TEST_ENV-NXT) \
			--environment $(TEST_STAGE) \
			--output $(DOCKER_APP_PATH)/out/report-$(TODAY)-$(TEST_ENV-NXT).json \
			$(DOCKER_APP_PATH)/artillery/.artillery/ui-portfolio-tests/config.yml

debug:
	docker run -it --entrypoint /bin/sh $(IMAGE_NAME)