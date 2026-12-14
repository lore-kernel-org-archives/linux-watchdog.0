Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236567;
	b=lBCtl3lJ94G9GrxZ07sVKuP0ZCjkMf8DN/nvTqRl1j23FE2B23Y1EG4CYPiaP8vzx8g+
	 x/+3UP9BLYqpeEv+oksysDaNEugYIHUWAoD24AeaKpL823S90n146vW/8tDqkowRuqkUk
	 IDUmgqQAJf1fDhVPvQu4PJW/zq4/7lk6wc/dXdygJ0t06rjY+Q/INhP8rwfgj0uLdKVKJ
	 3LiyA2J9k9oWhXe3EXO2Wi/k/bZjMu88T/zHSbB6NkhobhJUpDZvxIclfOTJc4L4GiiU8
	 qol9uEwpKUDuHyY28SMkzuX1NEUprdOSNViR0da7DGmslWwpe/M6LJ2tWkvK0/KFDuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236567;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h3T/AIAA4n4VAlA4jcGeHs4PUoCt6kSelnwcY0vasVU=;
	b=4z5HljxRI79irtsV2JGsIc6IztgSS8llazxeBH1lBlrtQ3Hq6fl+TJ5AqEOS7/sXhxOB
	 /EcoaABCrELpk07e5UmCLiZLy42u07UiufLtf8ibHKP87+BJrnh4SqgcbtCv41Oy9ZzpT
	 +4E4C/MeU6NwI1EZAU3NphtXuxzHyRCHPxLsujtyzT8E3iYOD1fXVRUlg7FfBbYg5q2PD
	 4VzNzexw0tXRgjs4deiGVHAYzQHOUzxHM8tC1avvTKov/kPG+MPsY+ZHT0+UBEf4D4n0k
	 4kWk5sW0bj77gLUKLNBGoDsQvAroOP5QIeNcXOa81RZDm8ZAMCkaxOp36/ZYEz+Wzaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qPYYpoAw;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99E860A3830;
	Mon, 14 Dec 2026 08:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C99E860A3830
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qPYYpoAw
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797236558; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=h3T/AIAA4n4VAlA4jcGeHs4PUoCt6kSelnwcY0vasVU=;
	b=qPYYpoAwrX4tjL64aHmdlaxeoW53qdBeMb6sNGab9uptnFlPJ+FCmngw3fH7BAauupekdcHy/M6KUWloRFoZSsGZQV+MiA/Mw67wSEcbfLQLSNacSJ8k6LcnmKYamqsZbtvDptpAMqPo4e6GYmxsr0oxlXTsRv0yLelJ3CwnECA=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.5160925|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.14474-0.00123841-0.854021;FP=9026294164732766181|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kNK28Hh_1797236557;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kNK28Hh_1797236557 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 16:22:37 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-watchdog@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: Re: [PATCH] watchdog: alim7101_wdt: honour nowayout in WDIOC_SETOPTIONS
Date: Mon, 14 Dec 2026 16:22:37 +0800
Message-ID: <20261214082237.52844-1-zhugl3@xiaopeng.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211101655.1859879-1-zhugl3@xiaopeng.com>
References: <20261211101655.1859879-1-zhugl3@xiaopeng.com>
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

Following your policy for drivers that do not use the watchdog
subsystem, as stated in the reply to the pika patch of the same
series, I am withdrawing this patch as well.  The problem it
addresses was not observed with real hardware.
