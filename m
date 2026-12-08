Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700987;
	b=l4J6b9u1gngBhtYR1KyKrfgDGKoVwK05BrtJiy+JPcpcUeqA7cqTxCbWj9XXPaVTJ0wk
	 7y1czb5TmHkO5PF+4nZHrCTAALXtJJFLVT/mCKcqf+pKPvvi025dC31itkvUpD0GGeVPG
	 zetqvIF3kOTCSWHnT1hf2qkqc4JpQxO1ZpILJdiyDAH4to2Oi56Nf1jPOWKkKiCZ5m9BS
	 ySCc/35CXh0ZrObfTmC+GYQ3pZ235saGf5QwBqTfwQSNgcM4GnnVxhE2dKx77Na/I8OmN
	 g5teXPH365srvLB3w1kbTn2VlHeu/YNoRcdnKrw9ioxmDNhvNtFfdbc+BtOJ153WCTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
	b=l2d+AEeYXP2bFG/MFQNWkugic8dzht+S5XLaafWo6lPPff+EOZmQfAcLgTjbYhJgPryJ
	 iJ/zXZzMBANdt/0A88foMOwvmRMo3nZg5XgMehTEn790orCKCklvqGa7GygB1nYAFczfh
	 52p2vZM2e2fX7DetKdv1kfl65clUAia5pxgqOecpf2nJRxuq7CeEYsJ4JKTgx5Zt++soA
	 mt2fuC6chn+Fk5VNDsSvRpJcp6W7LMyFvSAJtuKjlnRDmV3tBI3fAf+YclJ2hJOIEI+sr
	 7QluW2helF6vlrYIgGcXdP1yenAZlH84kLCiXU6TBv/SQXJ5HPUmkyQ3mvAMERQUlzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMJ651pU;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EA08606A699
	for <linux-watchdog@vger.kernel.org>; Tue,  8 Dec 2026 03:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EA08606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMJ651pU
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b345449fcbso412111c88.1
        for <linux-watchdog@vger.kernel.org>; Mon, 07 Dec 2026 19:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796700981; x=1797305781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
        b=aMJ651pUEY+b/6Hgm3VdcfDYQs0bdHgoboVULJDdBoSbQtHGnd7EM2kjVOrx6Tm+yN
         XzCbneR48kYOgrv4YYK+VOnfmUcE9kl7AKiaEvmsbPhoFJPcZv/sMePucinaDm0Nu26C
         J/MSqqVFvpYwPJKo7PSZGZIpZr1jGqGOMMKS62ptpVfntlacld8E47aXVyTlPvBO9EG7
         m2pSIW9f5nYGD9RTDMTWU8M7a06qmBMZ0FObpkb6GKSaO0B41Ks0+BLDn/EC8LAOgtaT
         Co1MaS+FKw33I0FSnJEPdxuML+y0r3xf6noSYO2gUDrYxhddBRcTcyJjPio55Mbh37k1
         Vy1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700981; x=1797305781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
        b=CQ2KKfbq1uu0pgHq2xuNsnvYW4zp2HBBGiVKSYGXoOimEBTY8t2qjLw6VGILXQVJzk
         MEo+kLZxV9oVNR6JLbx0XNaN7sT3EDAAu+5dVsOI5PXMEXJoTzajeIEZAPQiS/D5TZpW
         7AuxgTR4kJSMG1/Wesgdk4uQY3jYh4qH2rRWOuA5K2HUtmYYHDKF7Mkx+CWEydovqvG+
         6Oo8W8vhmBt+HRHmlURv99JxOssT2NYYTCpwbG72Ig6gnUdUwkYlEu60mW0YS/niOzJ2
         YMK5GJ2kCFczvF+XspCT3nbpSb9bf2LMCX3Gvv0nsKz+rNR+oQ4gy0CZZkOQOtCwsPmM
         OqcQ==
X-Forwarded-Encrypted: i=1; AL+hErEiirNb4kwobUWOAlVkt5kiw67f2/pYrDCt584vHrAEJAEoTow5NkC4zuGjDnMdRcXQWYwRVp8EWIrnbQYRqQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Y6/aJecjBIP2iSW/QAW/KfM67ecdWMWE/pKQkgnfE3hDQslCj
	7rqwVwxO6YCMzet/b6NvgC6KT/k9ZaJoy+Znad08lBu7ScY9OcBOXPx0
X-Gm-Gg: AZFdTZdL1VSL5vXUP4ToUsvbraqX2sUVxD0NrmO3NjkGReVgJn9pAbifTzFTYxCBcuC
	bk+hwj/wmvz1h3PT6CeztkUZuqIvjSC0Jc9hu6d3cbchfTYQVI+jqjn4wV2mXvOagyqvavABct4
	XUQkXZu89ZI/FEj57h6iDRJQHz21gzCLNYrnsqc9KGqdC/oPpw+wL16DFLBRbiMlmIb3lz4lJ0o
	RhrVIf5mkePViABe6bQjT30GE7cUlRNhsBJ2piCFkfrQCQZPUIHF8CVpjOo1XpfqReSbl1aZYzx
	LVFJV5cGAEYhXtia25Avy3oVJVEmvo/3+gpMSGXxbf9J2HqbxvWex5bnvqlKncAMyqU+1fPQmKl
	qLWKhMrfP82b1PrAQ18Owl+Mrzce2ID3aw3pMhfNVFrldGPKLSP27GoO/zfyeUYAdEGdrIA5MoQ
	qqzKXqNQHxHZ7V/b88qfHzIkC5SKj0ltUmcuI4hcd4+5kVvBLh2q4ngzz1VnQJ2rbG23fA3DCIF
	XPNmJzoaGndN5CepDNls40f5/FvjwSXfQgjsqsCYVgdbzpkwBlPmlVFLPYga8h6EW/JbuLb+T81
	l0PATV+9ahi/JwnZAqKdODWxuIPM1NVWnncEsRV4GwaF9Nou4Rt0XHvE9ZHijvIZZsF5/8zFACo
	JP3RZwuGDFfYPVKz/UD4JIJMeI/1M8tXIkmX1TPcpKO4ImA2etPkq0ncSGw3MMDk53m+C/sJzsP
	D562+Q24GWrskPVWjEhtk=
X-Received: by 2002:a05:701b:220f:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b5d7104ae6mr11494617c88.12.1796700981391;
        Mon, 07 Dec 2026 19:36:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm37345803c88.12.2026.12.07.19.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:36:21 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Wim Van Sebroeck <wim@iguana.be>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	stable@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jonathan Corbet <corbet@lwn.net>
Subject: [PATCH] watchdog: it87_wdt: remove documentation references to removed module parameters
Date: Mon,  7 Dec 2026 19:36:11 -0800
Message-ID: <20261208033612.54289-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Documentation/watchdog/watchdog-parameters.rst documents the parameters
nogameport, nocir, and exclusive for the it87_wdt driver, which were
removed in commit 1d7b80394c48 ("watchdog: it87: Convert to use
watchdog core infrastructure") and commit 893dc8b5c978 ("watchdog:
it87: Drop support for resetting watchdog though CIR and Game port").
Remove these parameters from the documentation.

Fixes: 1d7b80394c48 ("watchdog: it87: Convert to use watchdog core infrastructure")
Fixes: 893dc8b5c978 ("watchdog: it87: Drop support for resetting watchdog though CIR and Game port")
Cc: stable@vger.kernel.org
Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/watchdog/watchdog-parameters.rst | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/Documentation/watchdog/watchdog-parameters.rst b/Documentation/watchdog/watchdog-parameters.rst
index 348229ffcb43..140cae872cf2 100644
--- a/Documentation/watchdog/watchdog-parameters.rst
+++ b/Documentation/watchdog/watchdog-parameters.rst
@@ -267,13 +267,6 @@ it8712f_wdt:
 -------------------------------------------------
 
 it87_wdt:
-    nogameport:
-	Forbid the activation of game port, default=0
-    nocir:
-	Forbid the use of CIR (workaround for some buggy setups); set to 1 if
-system resets despite watchdog daemon running, default=0
-    exclusive:
-	Watchdog exclusive device open, default=1
     timeout:
 	Watchdog timeout in seconds, default=60
     testmode:
-- 
2.43.0

