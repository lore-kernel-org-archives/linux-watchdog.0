Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734220;
	b=nxCiCpUDKxIAJrSKSOHCfrpjxUhS/708ATdsWOf4474yhLzw+B4S5aanFQnXBNzuaRBz
	 sm9edhO7+dus5lMVEfaZ/UuqZE7kktAAsbIg0vOtkQ1gYHo+Id4VtH0l7zQoaz3SalVyw
	 95dK4u08V5JWbYvDcKY5AR7ZhCpCGhK1CF/Ny0tNRINZIdKk8A5SM1HwB5UJuF10ZW3w0
	 GiGKTR7cdLhZQKyU6mzEBdLKtaMMx4FhWwyKpIGa9lvCfVR7l4MiggZYerF1vMiXyLuyH
	 ygDQ7rSZnDXlYYp7M3F/QnRu9pqPr2b/lSR0vOCiHkqGsm6rusUGeg2v6L8W3q9BWtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Kb/JJDoCcN7szMelU3JQm3bMlMUBBnfJQOhG/mr8S7o=;
	b=XfTUqb0BOCaJxxxrLU+7iB0yuvumoXY3Uu7n5qIPg3Rc8dNRlRlhYu/L1wcGQb0TVrO0
	 pnVy4tO8fQx1smHf69II+v3YoD2elP3SULxibrMfxUOqnuvOA1g7Sw9mhvU+x/80++9+w
	 k7Io6rWoRAwShh182QogZwHZHVSdCelnvkPH0Oz5AxEZoeSipm2xEnzzeITdsbPp5B3zB
	 6jYBRoTjILWo+pHb9Vejo/1jKHjES4pldkBpwsdguRKDPafxrTGwSvlnisSXOFBb8A/Km
	 r7U3MuI9jzNwG+RJRMj+m8wzIC/lMvQTJDbOjxNuMXJU/q1dj7Ne+bH/iOtfZwDHmaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUduYl5+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21857606A333;
	Tue,  8 Dec 2026 12:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUduYl5+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C3F21F0092B;
	Tue,  8 Dec 2026 12:50:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734219;
	bh=Kb/JJDoCcN7szMelU3JQm3bMlMUBBnfJQOhG/mr8S7o=;
	h=From:To:Cc:Subject:Date;
	b=WUduYl5+4hQJYC6umkgYDXSl53P7MdpU+f4evrkhhlV04BJ7F32O/aWA9jNIHgx9S
	 9rQasqmG/rd6ta7MVEejLIw8tYfIyjNRFao1E8TA4Uh+M/yA5hTB4rjTx2aliCU2O3
	 B8rE3UuCQ+AfbeYv5Bf9nKZTuesD4yM3g+ElRFjGh+OR3y2ajfHfj03xtRYe9PUli8
	 U2Jh5VonizpuIGBcGxlA4S/wqj/GWfDHYFSHJV0ZUmaRj7kc13TbeoZxOBQ/6toj39
	 rxtPPa/Bn2+pfpbh33x0jOCe4DxDBxteVH3NEeUHpTpFksZ6aucALwjdQ8MByluvXS
	 8g9zSys+d1q8Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>,
	Alan Cox <alan@lxorguk.ukuu.org.uk>,
	Artem Shimko <a.shimko.dev@gmail.com>,
	Cavium Inc <support@cavium.com>,
	David Daney <ddaney@caviumnetworks.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org,
	Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Primoz Fiser <primoz.fiser@norik.com>,
	Serge Semin <Sergey.Semin@baikalelectronics.ru>,
	Support Opensource <support.opensource@diasemi.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>
Subject: [PATCH v2 0/3] watchdog: Fix 3 remaining critical and high bugs across watchdog drivers
Date: Tue,  8 Dec 2026 12:49:54 +0000
Message-ID: <20261208125014.4059679-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

v1 => v2:
 - Rebase onto next-20261207
 - Drop 3 patches already applied (rza_wdt, sc520_wdt, wm831x_wdt)
 - Update da9063, dw_wdt, and octeon-wdt to address Sashiko review feedback

Cc: Aaro Koskinen <aaro.koskinen@iki.fi>
Cc: Adam Thomson <DLG-Adam.Thomson.Opensource@dm.renesas.com>
Cc: Alan Cox <alan@lxorguk.ukuu.org.uk>
Cc: Artem Shimko <a.shimko.dev@gmail.com>
Cc: Cavium Inc <support@cavium.com>
Cc: David Daney <ddaney@caviumnetworks.com>
Cc: Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org
Cc: Mariusz Wojtasik <mariusz.wojtasik@diasemi.com>
Cc: Petr Pavlu <petr.pavlu@suse.com>
Cc: Primoz Fiser <primoz.fiser@norik.com>
Cc: Serge Semin <Sergey.Semin@baikalelectronics.ru>
Cc: Support Opensource <support.opensource@diasemi.com>
Cc: Wim Van Sebroeck <wim@linux-watchdog.org>

Lee Jones (3):
  watchdog: da9063: Stop ping worker on system suspend
  watchdog: dw_wdt: Guard shared IRQ handler during system suspend and
    resume
  watchdog: octeon-wdt: Serialise countdown and IRQ state with per-CPU
    raw spinlock

 drivers/watchdog/da9063_wdt.c      | 13 +++++-
 drivers/watchdog/dw_wdt.c          | 24 ++++++++++-
 drivers/watchdog/octeon-wdt-main.c | 66 +++++++++++++++++++++++-------
 3 files changed, 85 insertions(+), 18 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

