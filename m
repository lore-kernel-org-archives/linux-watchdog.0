Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027374;
	b=OptiDTt7r/J+bKH6duAsqxFXc27Gx8IoeE6FAmskrkglGnI+nDTVcSC3QTVIacJM6VLo
	 KIIKqCP2nWmZUEsaR1NowvVLMZ9+9in4Z06MmaPu2Qcw6YesEu7Ghn2zqFsjSxEaHCC4D
	 TUA783EKLkqxNC95EzLIuSZZXTdx3XQXvXgWC21tkY8MSkEEtTRubUa4aQSQIXdDRGoBW
	 O7ri0YjNelQ+/tnYmzDPM6+MbXFbZRdrq1SOoa4Ne4lHIgaeZyt/R/xKxf4FYOKDpwgc+
	 N9Aq8Ob2ob8TWnDfgbHK/mgtHB9YqlX1OijT70jiybsQrZAUeROgeFrfKeCaVWiGOKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3rRG9ofzDQoqDNhvpqqwjcnaiUxFs8avVC7qemQ11Xk=;
	b=Wy3nTf6O97SbCyHdnAZ4dkxLd4PlUVtkr/n+T2C6wczRA5iEOJPiPtAddJ8RdRqgcud4
	 xReJFh8X7/dGYMz4T8Ztrc8+YGbV+jA6JdrVwoYearSWzYR1iz6cIrpiuomyRVgyoeVv5
	 0TctQT7T5UvB2dn3qsoDQIuUbT3r0UEzEIneW4QTqVJ+01O4PA+bQWcnnZXu1USbSFf9g
	 8uITaoEkK/nhTzVl0waGDIWTe6cLkYS8sKiSZP67r1+KPx+go6YgOae+y58t2rkdb9r6k
	 4Ia+6gZS2/qSV4yprtXu7w+m/6CqjUXlHKhqPpUot4UJHG7OZbN6lKgR1XsNteWh5tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dHKzy+k;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C516606A31A
	for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 22:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C516606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0dHKzy+k
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f045b921caso8736455ad.3
        for <linux-watchdog@vger.kernel.org>; Fri, 11 Dec 2026 14:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027374; x=1797632174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3rRG9ofzDQoqDNhvpqqwjcnaiUxFs8avVC7qemQ11Xk=;
        b=0dHKzy+kuZ5ZwV8XJMQKXXK9l9nelrKvTqObNTUTQwd4eUnpV3f5p+jMDF2i+GHZwx
         AlTxFx4kqtoqjVJHgEhOxV32LlSmvVosBp8VM/kzXhwm979pq9udfPkZ6G1rQn9vfJM0
         nG9cONPZlTt+Idff47gBeOc0xxGv7tZiRdcNkfqe3CxCwWv0nIcSJr07iABGV/r7iaCf
         9mOezosJydmWUdlvPZxoMU6rS0LphVDVQIrnQ9BSZ6eyNRV1EUpClK5hJQIj6q3QJq9r
         9BMZNpjGw6PQVYbF1b8xHUMltsNg3Tz9UpqD7BIF7X6zoeTMt3bbYY4bWOgPYgt69OWI
         1RCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027374; x=1797632174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3rRG9ofzDQoqDNhvpqqwjcnaiUxFs8avVC7qemQ11Xk=;
        b=UxkbYxlBV7L7jGVBtg2SR07FGqyGHMys/K0lH4hRpREZmgncNnHLYmmS28sAjNmrgw
         YH29bJvDRvbSbIj+Epz4ZVAxGf3BKJr6L8zwgpFt261umteVA/JDFzq7r9vxRJF+FkVd
         EQD5aTHQS2RdMm/fu9Brm+CH/QfH/CR6ex6LHovCJqXscobLJfN81wlSRxOImZiWH5tT
         3Ql+/LXyfHZrai8+b8k6Xl1ALmKnDdUUc+kU5W8ylsHBj1b2H5K0xj1AHE4HrsNvxdE9
         8ARAzhPs6ErjbcWWcNBU2eN0hQBWoqarujB3Lp4fepvQgIZzMLPgZcV9JAmTSP9Z71Pc
         tUcQ==
X-Forwarded-Encrypted: i=1; AL+hErFeR0gKIkmBAPhIJBYIouHy1Xjwq1yPaGgl+X+5Bb1WgsHPF7MlspNwM85Cg+9XUOe8hmn7rbCNUUSFdVapVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEbBOTbYndz5F749OpFE6eoHaW/fmvziTXkP1Kec6m3y6HAJZZJ
	sz/b9gVIj6BvP7jKYKlwwAab8UGW6VVTLUQNtLho4WMtdKnXioskH6Ku
X-Gm-Gg: AZFdTZcqJDAGEDeF9IXcxBiLI9SU/IEIbF5TaZL0FX4P7sUwq/xx+yqZasmnUhKw/rY
	pUG5VpYnR74ofDjnnjQK329P9cGA4ekLzPpLwFj0AwRZIaP9L+OMwJ2ziHneV2m9crcYTtC9UpK
	l3S8zswjypzkqSQ08Ej1mNvmE+cPyoROEVKRb/8mjwqtWNhrPyx9indOh+X3CAUvKF99KimhdVw
	Oo9+ttkfZTOE8w8jv9xScP79O1HS60BK96LEWNM1S3pAxEub4eVNGBRPJdATfe79jC78Rfwshh7
	fAv4d2rxcZT7UwH9svrd71XXuzMdcOe0DNpMlm1YWZCgQoYxb2Hn81OIWuP5/xWeFxJh2RSnKSf
	8G25BzuR4xLtIZ5oCUSA2sccm3H0HG/6Tj5xq1vpsMI2QarOoi2DOdzMb8yXmUYilDHrNTMRdCj
	uvN/RTFzPKq8YcnKNj+0DVbw8BBIwWxRQH/bPxswvd4zpmjd8KwleNO96EcK1vMIIzUT6LlpS6C
	kbn1CBB7nVyalN8oFRaZ+pSoPeEQcrHNlDjrlHp03n02VcCOfh0bFuwX4QDE/ufh7Ks8LU7HpL0
	Jlx0JBQYMx9r3k0LB45BZi8dbTpySirsfC4qC9eWP69Oj9sKomPg2f2ncsf8LvR36nyPpjxZ56p
	sAUI1g+Hvsbvv5W7AoNiLJ+Mib5dRqkgMZoibUonKPN5lXCRPzVmEEi7hD2cSIOt8zlMcdmFOx1
	Bs+Hfx3KVaPvfIl7J9zLDxtv4/qrEBK4ZQJ9rDfPSbAvetzzFYnFiLgC0f6952
X-Received: by 2002:a17:903:2c07:b0:2ef:e465:5049 with SMTP id d9443c01a7336-2f47b7f0e06mr37314855ad.10.1797027373468;
        Fri, 11 Dec 2026 14:16:13 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a365dsm26453865ad.48.2026.12.11.14.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:16:13 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Ezequiel Garcia <ezequiel.garcia@free-electrons.com>,
	Jason Cooper <jason@lakedaemon.net>,
	Chris Packham <chris.packham@alliedtelesis.co.nz>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org
Subject: [PATCH v3 3/5] watchdog: orion: apply a new pretimeout immediately
Date: Fri, 11 Dec 2026 14:16:02 -0800
Message-ID: <20261211221604.263555-4-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211221604.263555-1-rosenp@gmail.com>
References: <20261211221604.263555-1-rosenp@gmail.com>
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

Without a set_pretimeout operation the core only records a new
pretimeout, and TIMER1 keeps counting towards the old one until the
next ping. On a Linksys WRT3200ACM, setting an 8 s pretimeout one
second after pinging with a 10 s timeout produced no pretimeout event
before the next ping, and setting the pretimeout back to 0 did not
cancel an event that was already counting down.

The watchdog API only allows omitting set_pretimeout when the driver has
nothing to do but store the value, which is not the case here.

Add set_pretimeout. The pretimeout counts from the last ping, so when
the watchdog is active restart both counters with a ping.

Fixes: e07a4c79ca75 ("watchdog: orion_wdt: use timer1 as a pretimeout")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/orion_wdt.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 54fb22a94ffd..7dcb415b938b 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -226,6 +226,21 @@ static int orion_wdt_ping(struct watchdog_device *wdt_dev)
 	return 0;
 }
 
+static int orion_wdt_set_pretimeout(struct watchdog_device *wdt_dev,
+				    unsigned int pretimeout)
+{
+	wdt_dev->pretimeout = pretimeout;
+
+	/*
+	 * The pretimeout counts from the last ping, so restart both
+	 * counters to apply it now rather than at the next ping.
+	 */
+	if (watchdog_active(wdt_dev))
+		return orion_wdt_ping(wdt_dev);
+
+	return 0;
+}
+
 static int armada375_start(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
@@ -425,6 +440,7 @@ static const struct watchdog_ops orion_wdt_ops = {
 	.start = orion_wdt_start,
 	.stop = orion_wdt_stop,
 	.ping = orion_wdt_ping,
+	.set_pretimeout = orion_wdt_set_pretimeout,
 	.get_timeleft = orion_wdt_get_timeleft,
 };
 
-- 
2.56.1

