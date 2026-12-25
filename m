Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.19.1.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798214873;
	b=YWfTpWvTUoA3AuL9HJH0uryOznEx6VLki1gXhOmbEsiAgmxIaN1bfpX4PfHKi0gK4mrP
	 sU0SOhYxHXnySxy4R+j5MfOOrcNaBSyD2mEwCV7XjOCsDdjg+oEEsjjviGf3GQ0flqTkE
	 AYVEDPSppR/1KtjiwGBx0QGNCBWVAzgx9Z9sC6IvrOxD0U9EKf0rt/d09LbTHu55waNxB
	 0VLwC980xzbOudmFD7ZHEZvpgXCVpPDvz4BaWsfAOQs2HNT8Na2SJYCX7SBlotoiBzS1h
	 koRA1JynMAhjjeig90sOySNNA3e9zg//Dnct/d8cZWWWBLcHgN9vGhqw8O426hG6/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214873;
	h=DMARC-Filter:Received:X-Spam-Status:X-Spam-Tests:Received:
	 Received-SPF:Message-ID:Date:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-PPP-Vhost:
	 X-Virus-Scanned:X-Virus-Status;
	bh=wTybRKRoeVk4btxnzt09cXCgRM/HFQyklK37hOMqywc=;
	b=z2ulIuk6ZXxYIA/+BZ5oV1xA9TixtP5lTU4Qd4QZG8OS6FbISA8spGKT+ykX3Hjpr8aM
	 Sm9k/BnCOcTgxyzdqwVrCmfmPRt2/KQwiKWUq0eeYOt2crxPHKwxmBAe2bmT7FyBfB7HV
	 dy8ddmofwQTMwjZPeJoNFinzgXH7t/HtZfkT0dWTZm1fDWw841meKH7oPPRUFcjo+oIRI
	 6Y2uG6vyPyevFBNiXFDzOfUM4EyoajTVzglDd5giW0PCTwPIaYhQzy41NJkveIgqu9ljA
	 0vO60smFcmGVZ4xjR7W8w4E8QQluB7QyalhBS/nR9I5GxCKKVvVT/z2pA4zK2ynq3Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=11110b.de;
	spf=pass smtp.mailfrom=11110b.de;
	arc=none smtp.remote-ip=84.19.1.238
Received: from sm-r-010-dus.org-dns.com (sm-r-010-dus.org-dns.com [84.19.1.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9872606A321
	for <linux-rt-users@vger.kernel.org>; Fri, 25 Dec 2026 16:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9872606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=11110b.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=11110b.de
Received: from smarthost-dus.org-dns.com (localhost [127.0.0.1])
	by smarthost-dus.org-dns.com (Postfix) with ESMTP id DFF57A4883
	for <linux-rt-users@vger.kernel.org>; Fri, 25 Dec 2026 17:07:43 +0100 (CET)
X-Spam-Tests: AWL=0.587,BAYES_40=-0.001,DMARC_NONE=0.1,
	RCVD_IN_HOSTKARMA_BL=1.5,SPF_HELO_PASS=-0.001
Received: from ha01s029.org-dns.com (ha01s029.org-dns.com [62.108.32.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits))
	(No client certificate requested)
	by smarthost-dus.org-dns.com (Postfix) with ESMTPS id A7D69A4878;
	Fri, 25 Dec 2026 17:07:42 +0100 (CET)
Authentication-Results: ha01s029.org-dns.com;
        spf=pass (sender IP is 92.206.49.73) smtp.mailfrom=s@11110b.de smtp.helo=[10.0.0.30]
Received-SPF: pass (ha01s029.org-dns.com: connection is authenticated)
Message-ID: <0729fb71-dfca-424e-a0de-0355700c2962@11110b.de>
Date: Fri, 25 Dec 2026 17:07:41 +0100
Subject: Re: [REGRESSION] 6.1.191-rt71: boot hang on uniprocessor PREEMPT_RT
 after "rcu: Fix rcu_read_unlock() deadloop due to IRQ work"
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org,
 rcu@vger.kernel.org, linux-rt-users@vger.kernel.org
Cc: regressions@lists.linux.dev, Joel Fernandes <joelagnelf@nvidia.com>,
 Frederic Weisbecker <frederic@kernel.org>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Boqun Feng <boqun.feng@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <b2df3351-244a-4878-bfdc-ae1a1c1add8f@11110b.de>
 <2026-12-24-1-daily-reply-0001@kernel.org>
Content-Language: de-DE
From: =?UTF-8?Q?Sebastian_Drey=C3=9Fig?= <s@11110b.de>
In-Reply-To: <2026-12-24-1-daily-reply-0001@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179821486016.874407.5742003535865639913@ha01s029.org-dns.com>
X-PPP-Vhost: 11110b.de
X-Virus-Scanned: clamav-milter 1.4.6 at smarthost-dus
X-Virus-Status: Clean
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list

On Thu, Dec 24, 2026, Sasha Levin wrote:
 > It is missing its follow-up, "rcu: Fix racy re-initialization of irq_work
 > causing hangs". Takuo Koguchi posted a 6.1 backport of it:
 >
 >  https://lore.kernel.org/stable/20261224022416.30554-1-takuo.koguchi.sw@hitachi.com/
 >
 > Queued for 6.1, thanks. Could you check that it fixes the hang on your
 > board?

Yes, it fixes it. 6.1.195-rt75 plus the queued backport (and without our
revert) boots on the uniprocessor SAMA5D4 board: one boot from a test
loader, then 10 reboots and 10 full system reboots in a row with the
board's application running, no hang and no RCU warnings. Before, every
boot of 6.1.191-rt71 .. 6.1.195-rt75 hung within 3 seconds.

The same patch on our quad-core i.MX6 board (same 6.1.195-rt75 source,
CONFIG_SMP=y) boots and runs normally as well (6 boots).

Tested-by: Sebastian Dreyssig <s@11110b.de>

Thanks to you, Frederic and Takuo for the quick help.

Sebastian

