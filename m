Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079262;
	b=st1I7EuPWNUm/G/GHetHbo7AiSGnt7iSW5qM22hplgSOLalfqTs2cheNp2AuETlNSW7H
	 t43i7LAANtGegbdlGrhAtwfmcqk9eCXb759K96LR6nWgBWtexPvBj36XMVKDnnFuIHgKB
	 kndga+V1s7IWKkgMx+zo+RH+OSn6/PjjFfdz4qHqra49buZAGmPet+bpzsR3SaIcFpnxw
	 j4gno9hhgc8waieN4jlNKThq2cKUb18RNMOe6VnkdTUYWwVKb7bjQ4SMas8A1RJ20AD+o
	 7dFA4u/LJRc6XHmS2LplyGTgE/Owz6Ch7+y5X8VqkwHQ28UqwfLi2QzTS07a060oBjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
	b=PgXH3Vm/s2cLKzVPlCdZGv20qGCala9MTPelrLVJllrkV6W+Yc6qR2cu6dTFDbTJOvcm
	 ldMLwsq5bjM6U/K1VxsoqNluQnM3ozQnOgtYN1j/9iRO3iqSopRDuiyxeK0em0bnmlOdh
	 wYB1yWTmSg3vZZfdMof7VFZl615n7qPTIAz3+3YLrQ+4d/X76bkwyx1PzzQ68He4fRAL2
	 U1wxH/pvpm7rTVYNIbqJL3u/g1jWDHECHDJ7c/vvNxNUYMHbsHHtXoZVDD64hUO7hZBAI
	 duCnx9Q3/NZcRiv5lAQKLDmr2pX/7iWSb03YZ1CAQNXmUumeSfOVCtNTMIF0OJjgl9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8PGWhnC;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FACE606A684
	for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 22:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FACE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8PGWhnC
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so11964944eec.1
        for <linux-watchdog@vger.kernel.org>; Mon, 30 Nov 2026 14:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079261; x=1796684061; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
        b=Q8PGWhnCRBwx5GdwBzX1D6vm8RlKGn5C6D2GChlns6tOdNQo97OHt7rtfhjyiFt/uR
         i4vs1Yl/JdYtMfaBuOn7jOMrMIixgiZ2Si2bqkbQHgQD2cvnVliG+x2eGnCsvi1+p0TX
         Lx8F2hEyPTf4pz2O11i23KDskwtT2NthWatOOWpYP8XdITYPiT5RqYsNrEmHQapp5+YK
         7WOmc9lnqZetqmLZLVdVvgKRIMvJAjePGG/8YxBCekWqB2awLc9z/KxWuaGTiv5QQV9D
         +fkxEZblB+lT95DYQAN/As4tfqqJjfo9poCimb7l1gnkcsjFSEPmr80SzJArDd5yl/Ka
         r32Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079261; x=1796684061;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
        b=bAMRqLNsdK5dgOWAOBxffiNO/+cZBXWzo2xkaNEmGHgeQ3jhdV7NOVJXDLoVItOcdx
         GZjdomP5kj1aiobWiQh6zyDLz9Ko5GI6GwFBNg864DwWpp9huC8eAbOhjEZ6x3ZNchNI
         vjbGi6qQaDxqhxA/EMVABPQV5YZCThv59NJ8rgcbiRlEHokVU3rg5W7mnvrRQLzUYn3I
         SBlUAJgE7kKvyaOSHYmo3UUpjyfQvRqyOuCC6FgQFSABTn5mLGO6/vnkUFIZ7sEMAxbl
         EtS01A8USO/3A4LPGtpZ1jWjiFWhAMokwNTAGJWh0KDkQModBPE3IRQajqKTR3c22Cr4
         52DA==
X-Forwarded-Encrypted: i=1; AL+hErFCJqBRXEtOTSuBMmt7uVW1ULJG1bkjlG0Hubd8ZKKk3ka03cOwuwAttYm0C3FpZ5Z5S0nRNd5ofgPyomffhg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/pw6ZkA1rgWrkA+qfqnEsz8cJZWRxXPis5TEvACRRQOotNfuPx
	G/7n5r5w2i5bQPdP/1v3zWGNrMDpmU0SVPaZE6PEy1IjYcnVCJmxtIETnBLwIWoIxKgmMSiuZcw
	2ydzN/Fq3cg==
X-Received: from dydd28.prod.google.com ([2002:a05:693c:61dc:b0:380:d132:ca9a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f14e:b0:386:d917:8d8a
 with SMTP id 5a478bee46e88-386d91794ecmr15639567eec.27.1796079261083; Mon, 30
 Nov 2026 14:54:21 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:07 -0800
In-Reply-To: <20261130225410.98349-1-irogers@google.com>
X-Mailing-List: linux-watchdog@vger.kernel.org
List-Id: <linux-watchdog.vger.kernel.org>
List-Post: <mailto:linux-watchdog@vger.kernel.org>
List-Help: <mailto:linux-watchdog+help@vger.kernel.org>
List-Subscribe: <mailto:linux-watchdog+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-watchdog+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-watchdog+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-4-irogers@google.com>
Subject: [PATCH 3/5] watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	William Breathitt Gray <vilhelm.gray@gmail.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in ebc_c384_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: c36a483d8007 ("watchdog: Add watchdog timer support for the WinSystems EBC-C384")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/ebc-c384_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/ebc-c384_wdt.c b/drivers/watchdog/ebc-c384_wdt.c
index c80a28b09de0..e931f43bcc3f 100644
--- a/drivers/watchdog/ebc-c384_wdt.c
+++ b/drivers/watchdog/ebc-c384_wdt.c
@@ -78,6 +78,7 @@ static int ebc_c384_wdt_set_timeout(struct watchdog_device *wdev, unsigned t)
 }
 
 static const struct watchdog_ops ebc_c384_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = ebc_c384_wdt_start,
 	.stop = ebc_c384_wdt_stop,
 	.set_timeout = ebc_c384_wdt_set_timeout
-- 
2.56.1.839.g22a8290db9-goog

