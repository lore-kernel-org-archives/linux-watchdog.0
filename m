Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439116;
	b=n6JmHK+3iHFTI8IHui5Pzo/XOzmXY21Jy+8H5OMr/D5KkrcMDtcFxfCf2ru2nhkjEa/x
	 LDoCPuWQMwo3pqC2xU2jiohWR/0xuBy3lnVpcnyRQ52uQs9lRUrDw72U/XLedYpN3/IP+
	 TZ6nHp0nbqrC1s0HGkbQw8kUbA055K47qhnXMUTEOA73+3+suQumyU9G4vkpWEFS14tx2
	 NaNeo+VxgkbdoGZLudWLPMI8idWWS8LF+Ljxgyq7OQ6AUo2tUpTOffmhpMbK40bcffdji
	 qwFwCqUWX5KB4HYDvv+zRVtdmL4PMUySL4kvzGjOnxVgk5IKYLwEVss2odwOD3BE4IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439116;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sv3btmf2WdIE2fLV5ToGuLy0A3MFLLFrE56KJGDpLbY=;
	b=PH39haoX/6QGrO8Ig3hAhjTwZQNQ1zF9xwjOfn/07bTIRJn3ztbHCgO0MHuKRxnG6a7+
	 uHOPYYfACBHY9NnKBQ5cLrLh9z97ByCm9SauQmtm7FpJ71Ix336v0TjqpC1Ix3UqIjoVv
	 hZNaOL3DNKUTqYlqdpDTtIbml3WUcU7UlAv4NGgWiqVBrfvAeSeBil4K2FglXCcMfL5mV
	 vCx33vwP9+QxdmxfI58X+3rRayw4IaZmQ6F9gwByKhlGzDLQmmplTroZ3HvXHHcqk/lxG
	 F8aoO8ULe/J0p8YpaE3actlzJf+Ivkb605U61sARc3JGnEiKMdV782yvPlFNy46QX0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LZ+qJNA4;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD4C606A326
	for <linux-watchdog@vger.kernel.org>; Wed, 16 Dec 2026 16:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD4C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=LZ+qJNA4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=from:to:cc:subject:date:message-id
	:mime-version:content-transfer-encoding; s=k1; bh=sv3btmf2WdIE2f
	LV5ToGuLy0A3MFLLFrE56KJGDpLbY=; b=LZ+qJNA4WXBD/pdGczKe6U7NZJOS+q
	vdl2gg24JzgD9AZnO0WSzYcXSmtTtVd4Y+79D8O0w+l3biWiAXuo1vaV7E5wh1DK
	JAeTx+4bb13A4b9xpfpO3Tw/SmgX1GBzgHGTpJG5ppUMykCC3hGoOC5r1hLnL9qF
	ny9D43CxJq/LA/PGshnrDFqzN4VRHCyQK04/Z/XgI0vviB6z9li8aiulvFItQvBh
	vpQAu2dN9f1r5cuKLBaBkK2OIXxbMPtXblTVaaYnePw8Ac9EmcAuMeVDdhRLMRL6
	Ty4cZAYxx6cH1WsDq7SzHTevug4pFTU9X+PAcAG5MK8s4XHPHaEkLigA==
Received: (qmail 1113788 invoked from network); 16 Dec 2026 17:38:30 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 16 Dec 2026 17:38:30 +0100
X-UD-Smtp-Session: l3s3148p1@d5Go58JiKKgujnvj
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: linux-renesas-soc@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Guenter Roeck <linux@roeck-us.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-watchdog@vger.kernel.org,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>
Subject: [PATCH v2 0/2] watchdog: renesas_wwdt: add support for R-Car X5H and Gen5 SoCs
Date: Wed, 16 Dec 2026 17:38:20 +0100
Message-ID: <20261216163820.25441-4-wsa+renesas@sang-engineering.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Gen5 describes a second reset but only one clock and interrupt, so
update the binding description. The driver needs to be adapted to deal
with one interrupt only. Changes are described in the patch
descriptions.

Tested on a Ironhide board (R-Car X5H). Regression tested on a
SparrowHawk (R-Car V4H).


Wolfram Sang (2):
  dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H support
  watchdog: renesas_wwdt: add support for R-Car Gen5 SoCs

 .../watchdog/renesas,rcar-gen3-wwdt.yaml      | 37 +++++++++++++++++++
 drivers/watchdog/renesas_wwdt.c               | 22 +++++++++--
 2 files changed, 56 insertions(+), 3 deletions(-)

-- 
2.53.0

