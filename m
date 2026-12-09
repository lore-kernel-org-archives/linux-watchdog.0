Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809618;
	b=poLkGECgmNpBFVRzDON/4gkpIyK5sNV6VFGC708M/M5dtetQ7pF4JitP9WUQNua9bjj/
	 1klg2Wz6g8rBgj4GtBZGZKVirf07eOlRFOW+SjjzqdvbZec98DZkzvmZtA7onKjrTV8Zi
	 X1vOQ21zbVA/kay2TU8jw21vjgV6qaKU2G25EaDJFXPbVDeQ6dMOKDhLwlPhHDqeMGnUo
	 iQapvJFBkWrW9Ta0iEj+zoOluBdzaFH+YCCvLVOlNqkm/mc3b5fQsrkQs/Vd+6shEoc2T
	 3A3SInYCb7umL2KqexGJDsMS4iIB0/0YqJNqiABz6hOwiENJR68Zv9LhEGKa/pb4zgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809618;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=poOmtu8TiRVPqBZ2FRQCorh1NruifLw9I1PADq8eKz4=;
	b=0opPkgIxBmh0T+cFkuvdepHwbkPP+t1dJytTOemS/afaE+EAc7NhjSFhWn/TgS1YOynP
	 dFHPwIqZ80xjoaqYbj/vWTZoHAWjKZtxQSjHWVGC0dQDen6WbAGbw1MheILwVeUC6q11C
	 YEyOG7yarizkpuwKRN5RYuHZ1ibaLbRCP8MYrXG330aMcnbs5fuLlAEiISxhz5Im7M33J
	 yvPlOSH1t65Al/KD+tGREZ0Aitneme0eDSeoQXd0AeT6VcJ7k6MKTN0AKD/usqnoOobDT
	 avc/j2Y/NNd6wK3jTs6tNmNi5SnGy7lfLC2l1PIEWUrolN1rV13ujhbljXdjSDakmoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZdQ2O61;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ED3606A33C;
	Wed,  9 Dec 2026 09:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZdQ2O61
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 654F81F00A12;
	Wed,  9 Dec 2026 09:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809618;
	bh=poOmtu8TiRVPqBZ2FRQCorh1NruifLw9I1PADq8eKz4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aZdQ2O61LMVMLrCUDv5D7A8PkgGt0T0sfKqRgvCY/6NW4htJkBS6WAbCr+DvhhShX
	 HviP2DXuL7F3blbHmypWX2TZf6ksOmaMxr8pXktgFat0zbqvx91nKTKSg5j3LjPYjk
	 6lj4WTqtezWFyx9xlKHwSruvJuIoIJlN4z+1q2f6cxd2/DjfnLvHfdMZr6ttYQLhkS
	 yIZpYQM1jgk0eEgjbN4MSMAtiJfIRzgGuGr/jPPztzA+Nu8ZGKfKmNnRhDrLlf78vw
	 9pri3OFxTcm267VdInQTyYvrHKmEHwpaVp854PSnonSuLTUAPOWrp8++GFNlklNgtz
	 warPOz/0wxDDQ==
Date: Wed, 9 Dec 2026 09:46:49 +0000
From: Lee Jones <lee@kernel.org>
To: "Thomas Perrot (Schneider Electric)" <thomas.perrot@bootlin.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Shawn Guo <shawnguo@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	=?iso-8859-1?Q?J=E9r=E9mie?= Dautheribes <jeremie.dautheribes@bootlin.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>, Frank Li <Frank.Li@nxp.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>, mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Immutable branch between MFD, GPIO and Watchdog due for
 the v7.5 merge window
Message-ID: <20261209094649.GH12361@kernel.org>
References: <20261120-dev-b4-aaeon-mcu-driver-v10-0-a756687e7997@bootlin.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120-dev-b4-aaeon-mcu-driver-v10-0-a756687e7997@bootlin.com>

Enjoy!

Sorry for the delay!

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/lee/mfd.git ib-mfd-gpio-watchdog-v7.5

for you to fetch changes up to 597bd4ba343df842694bf0b761ffcd3e3caff985:

  mfd: cs42l43: Stop using legacy SoundWire IRQ callback (2026-11-27 09:51:51 +0000)

----------------------------------------------------------------
Immutable branch between MFD, GPIO and Watchdog due for the v7.5 merge window
-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEdrbJNaO+IJqU8IdIUa+KL4f8d2EFAmsZI1gACgkQUa+KL4f8
d2FFeQ//d0abCHCFUzIGndnnZPVe2tThoMlbKtwVANxwlpU/pfAnGdGk3fkuHFA+
FyCe+CDFr8HFaRWsCwzOdAyXtGv0SrkYd7rN7wImW9mhyq4b5lB3+aVXRg//eoNK
3WqxZ0DZDGdE1yZOLtmiVX1JP3wonPH+Ep1EShpyuVMyOsybAvXRwN9k288xWTE3
KPgvx5iK/p2P/yiQvMDYjQCMTlU8k3owNH1Yf6WyVhPA7LvYhny/UamS0REPwTA+
oQdowkBeBK6pxtgzk+F0T73oDmjnvqm8AJb//pfTxTTqRDwdxpZ/FsbJlYXKC4Fa
vXnhMDkGHaZIoZ5FIovkilXFEewTU94M/cy5vhDJLN3gTQv2siAdR1t/ELYBbJPQ
/TqOsw97a+ToPBTWqwzjwashNat/nlA45CXYeF6Jb4bhJ4SxTD440OhSrlCf1v5c
HLIO0CmRMCOof/PwAOArSx6fLXbIe8gDX0//meLyrWTbknIOKUkrAk8UMXBF27Tw
98+yuwH6dOTKTZaOkrzukODLEn/ziYalL5s2uQFbLX3i9fbvX0vNZPRDwAkCSvq8
Z5C6cukIzSRjtcJUvOZKPCbYa8QZf+Ve3xV8vuYQJunNEu2C15qnVNA6rhaRomT9
08QFp7N+QBEtYOS5uHfG2Hep+SluWpkoWN4+9G585Y00p8GsEQ8=
=jOhi
-----END PGP SIGNATURE-----

----------------------------------------------------------------
Charles Keepax (1):
      mfd: cs42l43: Stop using legacy SoundWire IRQ callback

Thomas Perrot (Schneider Electric) (5):
      dt-bindings: vendor-prefixes: Add AAEON vendor prefix
      dt-bindings: mfd: Add AAEON embedded controller
      mfd: aaeon: Add SRG-IMX8P MCU driver
      gpio: aaeon: Add GPIO driver for SRG-IMX8P MCU
      watchdog: aaeon: Add watchdog driver for SRG-IMX8P MCU

 .../bindings/mfd/aaeon,srg-imx8p-mcu.yaml          |  73 +++++++
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 Documentation/watchdog/watchdog-parameters.rst     |   8 +
 MAINTAINERS                                        |  10 +
 drivers/gpio/Kconfig                               |   9 +
 drivers/gpio/Makefile                              |   1 +
 drivers/gpio/gpio-aaeon-mcu.c                      | 235 +++++++++++++++++++++
 drivers/mfd/Kconfig                                |  11 +
 drivers/mfd/Makefile                               |   1 +
 drivers/mfd/aaeon-mcu.c                            | 227 ++++++++++++++++++++
 drivers/mfd/cs42l43-sdw.c                          |   9 +-
 drivers/mfd/cs42l43.c                              |  22 +-
 drivers/watchdog/Kconfig                           |  11 +
 drivers/watchdog/Makefile                          |   1 +
 drivers/watchdog/aaeon_mcu_wdt.c                   | 174 +++++++++++++++
 include/linux/mfd/aaeon-mcu.h                      |  46 ++++
 16 files changed, 823 insertions(+), 17 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/aaeon,srg-imx8p-mcu.yaml
 create mode 100644 drivers/gpio/gpio-aaeon-mcu.c
 create mode 100644 drivers/mfd/aaeon-mcu.c
 create mode 100644 drivers/watchdog/aaeon_mcu_wdt.c
 create mode 100644 include/linux/mfd/aaeon-mcu.h

-- 
Lee Jones
