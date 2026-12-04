Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414283;
	b=sKi3hlSnAx1pCemtZrR8MXSSgUHoCPqM8SQHyw2eJS1knT4xFwPWBar34tEzXkJCPdqm
	 weCNhK1RVKnuwcawHrgCbYuZv9NXjDt6ZkGfS+GWglUymXIz4T4rJqOIRwymzUwR1a4ki
	 JFID8eGdFWYRImpSwdlgi/i+fLr9NnMIL2CX0DoMkH7yq4T0nEYDDI0TjzllaN2mpiWFr
	 HygrBDuTWmWxP31FUAZitKtqqEy2AKnRgEG8eXmCKX82aq+vxf70/+D2RfoCf4jKld+q3
	 YXNyLEwwks447U6/h+Hn1fQQ560nXdq7q0FrcisTk2fIeteegypawp1T3jsyn/0/elw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
	b=1FYKeUDWzwp3Da5FZc3msfkyvScx7t0NZQrm53BG2besBXJKrVKfC1umAKPkc6+Wcp4B
	 g3RNpowo+3xM/qOG8JNSsOSky1kgBqJ9/xTpBaUN03U4DGOi8p/kychcZGHZB9xLkci5n
	 sgHk5Ez5sYEg9nC8NTmL4ug5oYIvOujKNr4xKivDlaV7COIV+oFlLwTcEe2u6Ewb3QvRJ
	 tkher2oqHTGAH8x4O5XnMUOa2iOeLc3oOmCNHyfbY9NQppSY+ff1zOts1x97N5D8jhGCu
	 iRuBet3BK6CO9GkT2Ar0X1TUdYFFSsWvpYKSVHZdtmoPcNBGH819awvjei/rIVhpuGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9528606A33C
	for <linux-watchdog@vger.kernel.org>; Fri,  4 Dec 2026 19:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9528606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=li5XPisH
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so1927564eec.1
        for <linux-watchdog@vger.kernel.org>; Fri, 04 Dec 2026 11:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796414282; x=1797019082; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=li5XPisHZojKZ3n1NL+I3d3DnIcxNcnl4VkUm6ZZ2d14LAgLpbo4/pyIFh1zy1e68B
         Pbvs7V7be+bHr1JXfvsnsgc3e441gS0zOIfGDcsevoyn98VyYJ2woNw81fWSUwM8vtRC
         rHjg1a57T9bwaOM4GH1lV9Dt+NXMoIbPb4MD2zhUBbd7z24MLON7di8ruPMKpX/j4nMj
         NfNfoDx7BZdviMQSFWNbb6kjD0NCHpKigPDQvKXfO/GUi1aizJGDLVwmMkvQtOatyk+J
         OARnTTTpKWnjiCpvUA4YAbKUeBV2caXA81XV8zNJqzwA3bJRFcBxmVfoKybDq5l77MpO
         +R9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414282; x=1797019082;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=blSdwKnzps9maQ48U4xHqRZ9IM1wCEWrJFgjRcVBMqc=;
        b=VCWeJR08CpNtComWnAchmZsBm514bvLS0sgIx7KIfdp7CdtpLi9WReFw+XAKaCHwYW
         8gk1RZgTVIV/girYjXZ9mjEgTBtqmueKjTCdftJhV99xmb6CVVdC3/iu0qJn1Sig8VK1
         DP0FK5FfsfYaZYh3UlbgEu+V/WXLXrKETjueSJh3serLbe+gjlObN2DFfAWVB7CVV+c1
         fh7YJ5YtX23F4QuobLeYLtdeK+N3oTZJTvyOBWK9obAMQ2erTH+kJw/Z5bPzMT5wIiLP
         cSuY7w1PK1G4y9wM91w3FkRVevvTpWTZ9RskH6NQpeL3gQT0o8lFY9CFWRSC3WEtyshF
         zKZA==
X-Forwarded-Encrypted: i=1; AL+hErEvbbdDTmlVQm7HQFNk+DuJtGCqbScvlQE53om6Iuxk0SM8wbcoctSppWTc4s9QZeShROUkklfVxDTiuSDRwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhCOkS3f3V0fL81mhf3T6OnYoIQjJlm0wez4ynap1O+FgArG1y
	NyQkFXp+XNbVK+ItpDDErGR0Q00OkMshsHmgEhEUBNNe1BIoXftkENI=
X-Gm-Gg: AZFdTZdk3R4q4jtDaTVnC3Pf5y+ICkahDSH1/UtMMZv3T527B/RWPwU3AZXoR3Ldpt8
	QnNy+SJHh/95agh2C+cm7j73TjD4jMehFllzkjXNioYpWkCCliNp7SmC9kjCoFVKlb7SGfg7VrB
	82LOgkGmg5KOrFhkfZ5kRFFfBakWLJc6J563fX0LF3j5zNv9u327vtYTEzSErymw0SmXQwi5prc
	XElCMnNasoKE9w31/Uy7CXK4H0Mg5Iu4cbXmEZE254Ka3kLpWzDiy7xZBeIqdHzaqpHJHruyS/R
	KxIrXtQ6tV6Hm0eHU9hXF0zBQPwBM47wgZzKC12iui9WjWa0w67YlT8GyptnkPQHtA2SNdc+K8H
	x9DNsFqlP9T8p496nSUHYStwS2G4avqD40cOrQhRYI8020FA2ppkKP5/GLcakFgF64IeI/QMyOE
	6ElAM3j9ATpzxocf6izA3fCcdMUihSKywW/BTzgh6Lt9XWR/n2IoUGpfIrYrLFfZ2NE42RYvf8b
	3j43VZ+H7Ir2Gbl6X2DdyBOUa/n13+FIPmsWotCo2nUoEk7WfJkAZSJ4tb1q1pGwEY3si6NLVtO
	KBgPjmjL0aqaoy04SFc4Ixvx+G0iBRftqDrONd7G9lxPSvcqPtrQx0BTuFM+rg==
X-Received: by 2002:a05:7301:42a:b0:387:3203:ace4 with SMTP id 5a478bee46e88-3875218b801mr2915977eec.18.1796414281730;
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([27.60.19.167])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207ac8csm11690207eec.2.2026.12.04.11.57.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:58:01 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: andriy.shevchenko@intel.com
Cc: aditya.garg@linux.dev,
	alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jic23@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 02/14] platform/x86: add backend for macsmc in intel macs
Date: Fri,  4 Dec 2026 14:57:44 -0500
Message-ID: <20261204195744.2906-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <axLL5X8wA-DULZgY@ashevche-desk.local>
References: <axLL5X8wA-DULZgY@ashevche-desk.local>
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

> > +	bool has_interrupt;
> 
> Why? Isn't non-positive value means no interrupt?
> 
> > +	bool interrupt_enabled;
> 
> Why? Isn't IRQ core provides something for this?

Sorry if i was not clear, but basically

has_interrupt means that there is a interrupt line present in ACPI and
the driver should write to NTOK key.

interrupt_enabled means that interrupts are enabled (NTOK written successfully)
and interrupts can be used for reading and writing, thats why when a interrupt
is missed, the driver sets interrupt_enabled to 0:

+	if (smc->interrupt_enabled) {
+		if (wait_for_completion_timeout(&smc->cmd_done,
+					msecs_to_jiffies(SMC_TIMEOUT_MS)) > 0)
+			return 0;
+
+		smc->interrupt_enabled = 0;
+		dev_dbg(smc->dev, "mmio/wait: interrupt missed, reverting to polling\n");
+	}

interrupt_enabled is not used anywhere else except in the resume code.

I will remove the has_interrupt variable, because you said non-positive irq means no interrupt.
