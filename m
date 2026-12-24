Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798149067;
	b=2f8ikQ4IaMw0/f+WjW58ybMhViimpUHKZOWNpEsPFY/E0g1UE4/QvZFd9N3sgwl93dLV
	 oifT2cOJ4LppMnLLSozZAl9uL/e2/dOgLqHCn/VEtvFy4s6v7VB02/nJWW5hQH7gMhlaj
	 JOtK3AMT/hUmVpiVrBeCIGj51KH+7m97sYMI1dpqeJtPfXZ64Erb8/juINF0Hcol79frA
	 CYHmBfrdVuZk1It0kIKjSEWaVeQ+Ld30ajTxfeV6oXjexrDMm+N48qXf37/ySHv9WNsp9
	 MEYBO4ShLYYeyIph4V2t+S36eIMcGUiinGIJpuSaGePDEeXqByy6LvrPGOj26RtEUrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s64g6Ircn4RHWZa/aeZdk4Vs/LdQH/4sMq7kf+tcHQ0=;
	b=RAUN88l26fc+n+Ks+mGfEuxYdAMGXil6R+mNLGcRGzLzns6QqLZXTTZQwZHwwlKHYzjE
	 uWtT+ezKUnqUvmLX03jpj8cO9Pnv1P7/SLsA0fTQZNs29LWe9D8fUrJTh4IgRKFLzYB+X
	 vvtkOqC3cOrMUmAnXpBUMMaHE2Du1wtj0bn72mk6gMYENRwWtnZFGwWCijxre1SUjN92x
	 3EG2by+RKwKTV38nPtd67SutspM7xLLhsphJC7rI73wSoBc4Q3szsCdPkwh5GQFLYlg9D
	 UjBbNrFujvGATPrSUF7PWGRYet0pbqaBp7BxoQn1/bISBH8il5Mep95niudg6L0kSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA8z7+0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0194606A31A;
	Thu, 24 Dec 2026 21:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oA8z7+0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37A1C1F000D9;
	Thu, 24 Dec 2026 21:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798149066;
	bh=s64g6Ircn4RHWZa/aeZdk4Vs/LdQH/4sMq7kf+tcHQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oA8z7+0JnhjZt/Ra/UYnzCwIhW8QzMp3lQ8yZN6yKvR2EWaobgz3tDakM+Ip7FpqM
	 i63bV6H0GVCr4VyeFk1AEsl2Dl1Wyu90+0FxbJw7DIU1ZF059rAqVstsOwhdtP9C2/
	 FkDQEoOr3CEGKH4IRgTTYhmmNhqyfeDdokan4Xxoq3DZQS/8L1qIrvsE+5fxLunQyr
	 eTH25whNZUzkhvjAdBUFzeQSRmczfrcxrZB+U0ZT7uoOnbe8shOGWb8s8XxTm747yf
	 FOCRZKpme0JLtKwyCI9QtVI/ZQ4/Q3nS6CNQvOYmnf9XZ1IOGrVe168dwyPckXjpMu
	 iTmzE47TgXWQw==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?Sebastian=20Drey=C3=9Fig?= <s@11110b.de>,
	stable@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-rt-users@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	regressions@lists.linux.dev,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Boqun Feng <boqun.feng@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [REGRESSION] 6.1.191-rt71: boot hang on uniprocessor PREEMPT_RT after "rcu: Fix rcu_read_unlock() deadloop due to IRQ work"
Date: Thu, 24 Dec 2026 16:50:57 -0500
Message-ID: <2026-12-24-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <b2df3351-244a-4878-bfdc-ae1a1c1add8f@11110b.de>
References: <b2df3351-244a-4878-bfdc-ae1a1c1add8f@11110b.de>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 09:12:13PM +0100, Sebastian Dreyßig wrote:
> The commit message says "[neeraj: Apply Frederic's suggested fix for
> PREEMPT_RT]". Is the 6.1 backport missing a prerequisite, or does it need
> an RT-specific adjustment for 6.1? We are happy to test patches.

It is missing its follow-up, "rcu: Fix racy re-initialization of irq_work
causing hangs". Takuo Koguchi posted a 6.1 backport of it:

  https://lore.kernel.org/stable/20261224022416.30554-1-takuo.koguchi.sw@hitachi.com/

Queued for 6.1, thanks. Could you check that it fixes the hang on your
board?

-- 
Thanks,
Sasha
