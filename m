Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797775819;
	b=JcdB2R1XMwub0b9UCnHQvdoYErR6AJXvlPg02BtZ8Yz9bYMr7wclfloFCgS13p2ZKgfp
	 jw4i9lk9TtPSgX/Gx8tnR+JjZn0cZ7X0HKANszd7qL081Wh8vuCtTUBZFrdvVmVcDLl4J
	 ZoneQYQWcZjrxL7IUG+UPh53gu5laE6qiJTQzsG/7Fs+FT55E8o57XXb1fObNUXwpHdNC
	 dTbcxSC1rF/kh7+/DtIzun1yQgfq25bXRKcj4CADQmc8YB38jUKsM8piQL37A1MenbtPg
	 sIhCAAfQ78YtW7O64WVckUBZgqrEYBEcyPHjkrtPS4CWrvT5RR4dYh9XyUHmOriQNbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=i12GmQMt6iffUBKfNkNn2F9McMpaeUOMO2YzNTWiiTo=;
	b=dArCLMVFtJhbc4By6KF9bNv26tXZcPXxpfrQ5LR/s7aadhLsEXpN/F2t5h0fXgm1dAXl
	 PcIMd+4exiWGJhxc9HbYKjddyGQAO8w7i77w6h0uA5kmeYCeNQw9wJkiwXLiC7kegu+Ub
	 7Jyw3BW8TR4L30JYRCtTqWFFyX1zSy/juRjQVnq77rtnH8Uy+rZZ/8V4EOfbNzjyFdou5
	 ttl+4lgSaYtmWG35mqmHvDYY2Q1+XTAvyAjFTm+a85LL96Wh7NUSUgmGyFlqERxNBofUl
	 OKwhqz89lZ37iYt5ZIRMZcMJAo6SXyWIOh2i+5HInDB1mSw+Mdqx/myXlzB7Xykwqzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjq2Pd9D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D24E0606A31A
	for <linux-rt-users@vger.kernel.org>; Sun, 20 Dec 2026 14:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D24E0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vjq2Pd9D
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b8fb9dcb2fso2286477b3.3
        for <linux-rt-users@vger.kernel.org>; Sun, 20 Dec 2026 06:10:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797775818; cv=none;
        d=google.com; s=arc-20260327;
        b=iZLQruJ7C62XoKOzi3HBHhd/Fv67OjBqs44ydoWi8/+Ohyy71apmQP2pIwsXJRcMLR
         FljAWi2PPIwi8GbhrVcJEbRTfr6mSnRtbVgUDw+xZC6gIgUmRT5p08tyv/kQFLh5VGBP
         F1j2SWGb/AOO2GzxLJ137QyBhD+g30RSFK3TP3cgjNbC7hjdlTS8gQffQAQ3mItkCZsF
         7MIbloECi5QaZScKHXaxY5JA1keY/AJtOWEhn3Jn4wJLkAcl14p0J8aNGBOkrdHQ5sAN
         V1j8XBvCOuLmdcDE82nS8w6FVfZeLAtXyte7rnffybgkfiNJkU62T3JmGU8PLD482OBx
         rwUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=i12GmQMt6iffUBKfNkNn2F9McMpaeUOMO2YzNTWiiTo=;
        fh=lY/4AtxPeHW9PyaQglPl6/OKQWFQetEno1A6pXKBJXo=;
        b=V39gxfMZrSjU7jyF8HVvpTLQvgKmzjuarlZm02Y8LOX0OgQ3+xbsny9EsThTV92mjm
         Ez9lRLMJIJaajIqK0aIeE5Yk6Q4WkzML++aNkX3JoITEuUlwJFIQTINrwepJnDn/MVRS
         UgNmtMaBanzjKxiEa7yb8pEEHOlrhmaRnwZGqRiUgwW9j92aEaOYl+5bULOkoXqv2bTw
         f04oVsd23wxbA1oAu5SGKaUzd36+Y0BfUq/Sb3F6gmkOjjBmA3aFnGV3FfE37FNioBws
         wlNPLk6lcmADBFQQ0fXRoQAqEUIplgTmdfcmCPC5emGy83ZkvPQZsmk8VT0u4Xnl3s5a
         h8pQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775818; x=1798380618; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i12GmQMt6iffUBKfNkNn2F9McMpaeUOMO2YzNTWiiTo=;
        b=vjq2Pd9DEH8z9rNEqv/+0udUNwQ1hgGADSMN0eUa6+nH2RebKmtihMf6UA+jfai9cd
         G9NsT/bY/GPEozDmHcNulLpyxdaIgjRKYSb0NKk78J1bRRzONFj2r+uDxuTECL35AA/n
         o0fiofULxbCaYi2UfJPdm5AvT0dFy1HMtAaa2AU03/CB0juDIfoPakkPY8Y2MJYmZf9H
         q2hts8VjvDFSsua1VERVRSrDhfYMol6ALQR93N8N/kvTHtUG61PSvL+817UlQbSazzzU
         85XHuoofjq0vhcWOuRe56EwMRlkBMHcG5zj+nuh0SduXeI/jwF7MmWuCk3kptEBidXr7
         qwsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775818; x=1798380618;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i12GmQMt6iffUBKfNkNn2F9McMpaeUOMO2YzNTWiiTo=;
        b=GLjdn2FfP6ML3kPzTCMIuJJrPLHNfct/TJoP7JT/92XFMcWPVd7rl/TjOgibyVSSNV
         BeQ36AuDrsNFO3I2JmgoII8yuFOyPFt57id8R5rwSH57n1RhfZN8oFLYp9hogVm6otQ1
         HvrqsrOZuyykjQa7gEBKBL8qGhv6S7JELcDQVHj2avf3qYSNa8cCcPaYemBHpwwQdUHv
         aSLDl9mTimC7i1/1cTHWMoOy831UIMTzkecdnGcKO+mJ8ar6503p0kVj7n4ioxQEeG/M
         WSMqYEk/RQPmk6eiTV/Shh7tOowsb3QO/8jeEKIkxJySujsSgqHjt4w94rTfbxtQmWG6
         8taQ==
X-Forwarded-Encrypted: i=1; AL+hErGeGf7HIugoZfi33nvxuujUgP9F8EftC0nIirrPsRzaxirBIkowsIE+WeBx/hg7H5esZHd3QUStaVgfMJOTCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtxB390efAegS7AeQkBMTZiwAtAdeASPpW2DvuHc7j1NGYun70
	VH81PTVxdcQOucfhjiUDTG0RFBUx78RywoBbBc0yVjD7YUEWcvkl1cxGOIar7iclP1rKKSPnfnC
	l2a7ILNL6xHKbghsI4kXcWT+Z9lsAVJnTzcixrjw=
X-Gm-Gg: AZFdTZdI27LavY+A8W58fkPgdUV7zyG8uH9ZU6K7xE1UDVMO75/uwlDzMCj+KAk+W2h
	M2mFlVu87Me8M8yN7gun+Mb2/o1nVGnVmM8zdMZN0OosFHGZ1fHxv71LRXEEMv/VzkGKG/tt/9Q
	WacEtjw8pw6wKGlgAd4iQhJRok/zjMpX52vKdVtkbPjApazQmk+2tIjmSW4++Vn1JDZyuTYVv26
	dECrwrJYl7ztq79GrrjcN4yhV3tH1UXawu32+gM7hQAeZK6+GFojk/uZ1rjulXZUACOBKVPPCE5
	IRn5X9jiGDhxeSa/hjs+7/zQuTMBAYmR+eMDWQLyvcar3bgB5J2KvEDSdt3SbOP+ULC2ujoBXSr
	KxpZVLYpbIHb8QZl9gVnLEYVZBIYThIDVPC6GySQ9NvxtB5mmCCItlWAcP83xWu7JpfPLjaezGe
	bFwLc1IRX/Pe1nnVcI1lwIlwU2Q+sggFVwtEA=
X-Received: by 2002:a05:690e:12cf:b0:681:f133:2651 with SMTP id
 956f58d0204a3-681f1333f5amr285198d50.24.1797775817704; Sun, 20 Dec 2026
 06:10:17 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 08:10:16 -0600
In-Reply-To: <1795844918.22303.56574936672463@163.com>
References: <1795844918.22303.56574936672463@163.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: No Thanks <lord.xidious@gmail.com>
Date: Sun, 20 Dec 2026 08:10:16 -0600
X-Gm-Features: Aa3M54rMnBs9adRGGT_GKDSExtyo5jyZCwqqtkNooJUAYmRVhJQlI6nDseaO2pU
Message-ID: <CAJiLh+0QvskU67x2y8mpryq1XHg+f68o=ofynyX_0+bb=myA5w@mail.gmail.com>
Subject: Re: [PATCH] sched/rt: push a queued task when its priority is boosted
To: regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-rt-users@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000004b2d0663114ddf"

--000000000000004b2d0663114ddf
Content-Type: text/plain; charset="UTF-8"

Hi Chaosheng,

I built and tested the version from your November 28 reply, the one
that re-adds the pushable_tasks entry before queuing the push:

	if (oldprio > p->prio && p->nr_cpus_allowed > 1) {
		dequeue_pushable_task(rq, p);
		enqueue_pushable_task(rq, p);
		if (p->prio >= rq->donor->prio)
			rt_queue_push_tasks(rq);
	}

This applies cleanly on top of v7.4-rc7. I built it with
CONFIG_FTRACE, CONFIG_FUNCTION_TRACER and CONFIG_DYNAMIC_FTRACE
enabled and added two temporary trace_printk probes for testing
purposes only, not part of the patch: one at the top of the new
branch in prio_changed_rt(), and one right after
pick_next_pushable_task() in push_rt_task().

The reproducer is three SCHED_RR threads on a 2-CPU guest: a priority
50 task that busy-loops forever pinned to CPU0, a priority 1 task
that holds a PTHREAD_PRIO_INHERIT mutex, and a main thread at
priority 10 on CPU1 that blocks on that mutex to trigger the PI
boost. The low-priority holder starts pinned to CPU0 only and gets
its affinity widened to CPU0+CPU1 immediately before the main thread
blocks, so the boost lands while it is queued but not running, with
nr_cpus_allowed > 1.

Across 5 trials, the branch fired on 4 of them (the 5th trial's boost
happened to make the holder outrank the donor outright, taking the
resched_curr() branch instead, which is expected and correct). All 4
times the branch fired, the trace looked like this:

    prio_changed_rt: branch hit comm=pi_push_test newprio=89
donorprio=49 will_push=1
    push_rt_task: pick_next_pushable_task picked comm=pi_push_test prio=89

That is the fix working as intended: pick_next_pushable_task()
immediately picks up the boosted task at its new priority (89, not
the stale value it had when first enqueued), confirming the
re-add-before-push ordering actually closes the gap Sebastian found.
Without your November 28 change, I separately confirmed the older
version's branch does execute and has_pushable_tasks(rq) does return
true, but that alone does not prove the push targets the right task.

The kernel booted and ran all 5 trials cleanly each time, no crash,
no warning, no lockup, across repeated runs on both an unpatched and
a patched v7.4-rc7 build.

I have not been able to test the original pro-audio workload itself
or RT_PUSH_IPI interaction, since I only have a 2-vCPU TCG guest here
with no real audio hardware or hardware timers to reproduce the
multi-second stalls directly. This confirms the mechanism in
isolation, not the original bug's full workload.

Tested-by: David Fisk <lord.xidious@gmail.com>

Thanks,
David

--000000000000004b2d0663114ddf
Content-Type: text/plain; charset="US-ASCII"; name="0007-reply-sched-rt-tested-by.txt"
Content-Disposition: attachment; 
	filename="0007-reply-sched-rt-tested-by.txt"
Content-Transfer-Encoding: base64
X-Attachment-Id: 1b46d49704c27ee1_0.1

U0VORCBUTzogQ2hhb3NoZW5nIFF1IDxxdWNoYW9zaGVuZzAwMDQwNkAxNjMuY29tPiwgQ2hhb3No
ZW5nIFF1IDxjaGFvc2hlbmcucXUubGludXhAZ21haWwuY29tPgpDQzogU2ViYXN0aWFuIEFuZHJ6
ZWogU2lld2lvciA8YmlnZWFzeUBsaW51dHJvbml4LmRlPiwgU3RldmVuIFJvc3RlZHQgPHJvc3Rl
ZHRAZ29vZG1pcy5vcmc+LCBNYXJ0aW4gS2luZyA8bWFydGluM2t4QGdtYWlsLmNvbT4sIFBldGVy
IFppamxzdHJhIDxwZXRlcnpAaW5mcmFkZWFkLm9yZz4sIEp1cmkgTGVsbGkgPGp1cmkubGVsbGlA
cmVkaGF0LmNvbT4sIFRob3JzdGVuIExlZW1odWlzIDxyZWdyZXNzaW9uc0BsZWVtaHVpcy5pbmZv
PiwgcmVncmVzc2lvbnNAbGlzdHMubGludXguZGV2LCBsaW51eC1rZXJuZWxAdmdlci5rZXJuZWwu
b3JnLCBsaW51eC1ydC11c2Vyc0B2Z2VyLmtlcm5lbC5vcmcKSU4tUkVQTFktVE86IDwxNzk1ODQ0
OTE4LjIyMzAzLjU2NTc0OTM2NjcyNDYzQDE2My5jb20+ClNVQkpFQ1QgTElORTogUmU6IFtQQVRD
SF0gc2NoZWQvcnQ6IHB1c2ggYSBxdWV1ZWQgdGFzayB3aGVuIGl0cyBwcmlvcml0eSBpcyBib29z
dGVkCgpCT0RZIFNUQVJUCkhpIENoYW9zaGVuZywKCkkgYnVpbHQgYW5kIHRlc3RlZCB0aGUgdmVy
c2lvbiBmcm9tIHlvdXIgTm92ZW1iZXIgMjggcmVwbHksIHRoZSBvbmUKdGhhdCByZS1hZGRzIHRo
ZSBwdXNoYWJsZV90YXNrcyBlbnRyeSBiZWZvcmUgcXVldWluZyB0aGUgcHVzaDoKCglpZiAob2xk
cHJpbyA+IHAtPnByaW8gJiYgcC0+bnJfY3B1c19hbGxvd2VkID4gMSkgewoJCWRlcXVldWVfcHVz
aGFibGVfdGFzayhycSwgcCk7CgkJZW5xdWV1ZV9wdXNoYWJsZV90YXNrKHJxLCBwKTsKCQlpZiAo
cC0+cHJpbyA+PSBycS0+ZG9ub3ItPnByaW8pCgkJCXJ0X3F1ZXVlX3B1c2hfdGFza3MocnEpOwoJ
fQoKVGhpcyBhcHBsaWVzIGNsZWFubHkgb24gdG9wIG9mIHY3LjQtcmM3LiBJIGJ1aWx0IGl0IHdp
dGgKQ09ORklHX0ZUUkFDRSwgQ09ORklHX0ZVTkNUSU9OX1RSQUNFUiBhbmQgQ09ORklHX0RZTkFN
SUNfRlRSQUNFCmVuYWJsZWQgYW5kIGFkZGVkIHR3byB0ZW1wb3JhcnkgdHJhY2VfcHJpbnRrIHBy
b2JlcyBmb3IgdGVzdGluZwpwdXJwb3NlcyBvbmx5LCBub3QgcGFydCBvZiB0aGUgcGF0Y2g6IG9u
ZSBhdCB0aGUgdG9wIG9mIHRoZSBuZXcKYnJhbmNoIGluIHByaW9fY2hhbmdlZF9ydCgpLCBhbmQg
b25lIHJpZ2h0IGFmdGVyCnBpY2tfbmV4dF9wdXNoYWJsZV90YXNrKCkgaW4gcHVzaF9ydF90YXNr
KCkuCgpUaGUgcmVwcm9kdWNlciBpcyB0aHJlZSBTQ0hFRF9SUiB0aHJlYWRzIG9uIGEgMi1DUFUg
Z3Vlc3Q6IGEgcHJpb3JpdHkKNTAgdGFzayB0aGF0IGJ1c3ktbG9vcHMgZm9yZXZlciBwaW5uZWQg
dG8gQ1BVMCwgYSBwcmlvcml0eSAxIHRhc2sKdGhhdCBob2xkcyBhIFBUSFJFQURfUFJJT19JTkhF
UklUIG11dGV4LCBhbmQgYSBtYWluIHRocmVhZCBhdApwcmlvcml0eSAxMCBvbiBDUFUxIHRoYXQg
YmxvY2tzIG9uIHRoYXQgbXV0ZXggdG8gdHJpZ2dlciB0aGUgUEkKYm9vc3QuIFRoZSBsb3ctcHJp
b3JpdHkgaG9sZGVyIHN0YXJ0cyBwaW5uZWQgdG8gQ1BVMCBvbmx5IGFuZCBnZXRzCml0cyBhZmZp
bml0eSB3aWRlbmVkIHRvIENQVTArQ1BVMSBpbW1lZGlhdGVseSBiZWZvcmUgdGhlIG1haW4gdGhy
ZWFkCmJsb2Nrcywgc28gdGhlIGJvb3N0IGxhbmRzIHdoaWxlIGl0IGlzIHF1ZXVlZCBidXQgbm90
IHJ1bm5pbmcsIHdpdGgKbnJfY3B1c19hbGxvd2VkID4gMS4KCkFjcm9zcyA1IHRyaWFscywgdGhl
IGJyYW5jaCBmaXJlZCBvbiA0IG9mIHRoZW0gKHRoZSA1dGggdHJpYWwncyBib29zdApoYXBwZW5l
ZCB0byBtYWtlIHRoZSBob2xkZXIgb3V0cmFuayB0aGUgZG9ub3Igb3V0cmlnaHQsIHRha2luZyB0
aGUKcmVzY2hlZF9jdXJyKCkgYnJhbmNoIGluc3RlYWQsIHdoaWNoIGlzIGV4cGVjdGVkIGFuZCBj
b3JyZWN0KS4gQWxsIDQKdGltZXMgdGhlIGJyYW5jaCBmaXJlZCwgdGhlIHRyYWNlIGxvb2tlZCBs
aWtlIHRoaXM6CgogICAgcHJpb19jaGFuZ2VkX3J0OiBicmFuY2ggaGl0IGNvbW09cGlfcHVzaF90
ZXN0IG5ld3ByaW89ODkgZG9ub3JwcmlvPTQ5IHdpbGxfcHVzaD0xCiAgICBwdXNoX3J0X3Rhc2s6
IHBpY2tfbmV4dF9wdXNoYWJsZV90YXNrIHBpY2tlZCBjb21tPXBpX3B1c2hfdGVzdCBwcmlvPTg5
CgpUaGF0IGlzIHRoZSBmaXggd29ya2luZyBhcyBpbnRlbmRlZDogcGlja19uZXh0X3B1c2hhYmxl
X3Rhc2soKQppbW1lZGlhdGVseSBwaWNrcyB1cCB0aGUgYm9vc3RlZCB0YXNrIGF0IGl0cyBuZXcg
cHJpb3JpdHkgKDg5LCBub3QKdGhlIHN0YWxlIHZhbHVlIGl0IGhhZCB3aGVuIGZpcnN0IGVucXVl
dWVkKSwgY29uZmlybWluZyB0aGUKcmUtYWRkLWJlZm9yZS1wdXNoIG9yZGVyaW5nIGFjdHVhbGx5
IGNsb3NlcyB0aGUgZ2FwIFNlYmFzdGlhbiBmb3VuZC4KV2l0aG91dCB5b3VyIE5vdmVtYmVyIDI4
IGNoYW5nZSwgSSBzZXBhcmF0ZWx5IGNvbmZpcm1lZCB0aGUgb2xkZXIKdmVyc2lvbidzIGJyYW5j
aCBkb2VzIGV4ZWN1dGUgYW5kIGhhc19wdXNoYWJsZV90YXNrcyhycSkgZG9lcyByZXR1cm4KdHJ1
ZSwgYnV0IHRoYXQgYWxvbmUgZG9lcyBub3QgcHJvdmUgdGhlIHB1c2ggdGFyZ2V0cyB0aGUgcmln
aHQgdGFzay4KClRoZSBrZXJuZWwgYm9vdGVkIGFuZCByYW4gYWxsIDUgdHJpYWxzIGNsZWFubHkg
ZWFjaCB0aW1lLCBubyBjcmFzaCwKbm8gd2FybmluZywgbm8gbG9ja3VwLCBhY3Jvc3MgcmVwZWF0
ZWQgcnVucyBvbiBib3RoIGFuIHVucGF0Y2hlZCBhbmQKYSBwYXRjaGVkIHY3LjQtcmM3IGJ1aWxk
LgoKSSBoYXZlIG5vdCBiZWVuIGFibGUgdG8gdGVzdCB0aGUgb3JpZ2luYWwgcHJvLWF1ZGlvIHdv
cmtsb2FkIGl0c2VsZgpvciBSVF9QVVNIX0lQSSBpbnRlcmFjdGlvbiwgc2luY2UgSSBvbmx5IGhh
dmUgYSAyLXZDUFUgVENHIGd1ZXN0IGhlcmUKd2l0aCBubyByZWFsIGF1ZGlvIGhhcmR3YXJlIG9y
IGhhcmR3YXJlIHRpbWVycyB0byByZXByb2R1Y2UgdGhlCm11bHRpLXNlY29uZCBzdGFsbHMgZGly
ZWN0bHkuIFRoaXMgY29uZmlybXMgdGhlIG1lY2hhbmlzbSBpbgppc29sYXRpb24sIG5vdCB0aGUg
b3JpZ2luYWwgYnVnJ3MgZnVsbCB3b3JrbG9hZC4KClRlc3RlZC1ieTogRGF2aWQgRmlzayA8bG9y
ZC54aWRpb3VzQGdtYWlsLmNvbT4KClRoYW5rcywKRGF2aWQKQk9EWSBFTkQK
--000000000000004b2d0663114ddf--
